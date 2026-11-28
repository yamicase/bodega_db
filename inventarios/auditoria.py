import io
import json
from datetime import date
from decimal import Decimal
from django.db.models import Sum, Count, F, DecimalField, ExpressionWrapper
from django.http import HttpResponse
from django.shortcuts import render
from openpyxl import Workbook
from openpyxl.styles import Font, PatternFill, Alignment
from openpyxl.utils import get_column_letter

from .models import DetallePedido, Pedido, Producto, Empleado, Categoria
from .permisos import rol_requerido

DIAS_SEMANA = ['Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes', 'Sábado', 'Domingo']


def _filtrar_detalles(request):
    desde_str = request.GET.get('desde', '').strip()
    hasta_str = request.GET.get('hasta', '').strip()
    empleado_id = request.GET.get('empleado', '').strip()
    categoria_id = request.GET.get('categoria', '').strip()

    qs = DetallePedido.objects.select_related(
        'pedido',
        'pedido__cliente',
        'pedido__empleado',
        'producto',
        'producto__categoria',
        'producto__proveedor',
    )

    if desde_str:
        try:
            qs = qs.filter(pedido__fecha_pedido__gte=date.fromisoformat(desde_str))
        except ValueError:
            desde_str = ''
    if hasta_str:
        try:
            qs = qs.filter(pedido__fecha_pedido__lte=date.fromisoformat(hasta_str))
        except ValueError:
            hasta_str = ''
    if empleado_id.isdigit():
        qs = qs.filter(pedido__empleado_id=int(empleado_id))
    else:
        empleado_id = ''
    if categoria_id.isdigit():
        qs = qs.filter(producto__categoria_id=int(categoria_id))
    else:
        categoria_id = ''

    filtros = {
        'desde': desde_str,
        'hasta': hasta_str,
        'empleado_seleccionado': empleado_id,
        'categoria_seleccionada': categoria_id,
    }
    return qs, filtros


@rol_requerido(Empleado.ROL_ADMIN)
def auditoria_ventas(request):
    qs, filtros = _filtrar_detalles(request)

    expr_ingreso = ExpressionWrapper(
        F('cantidad') * F('precio_unitario'),
        output_field=DecimalField(max_digits=14, decimal_places=2),
    )
    expr_costo = ExpressionWrapper(
        F('cantidad') * F('producto__precio_compra'),
        output_field=DecimalField(max_digits=14, decimal_places=2),
    )

    totales = qs.aggregate(
        ingresos=Sum(expr_ingreso),
        costos=Sum(expr_costo),
        unidades=Sum('cantidad'),
        num_ventas=Count('pedido_id', distinct=True),
    )

    ingresos = totales['ingresos'] or Decimal('0.00')
    costos = totales['costos'] or Decimal('0.00')
    ganancia = ingresos - costos
    unidades = totales['unidades'] or 0
    num_ventas = totales['num_ventas'] or 0
    margen_pct = (ganancia / ingresos * Decimal('100.0')) if ingresos > 0 else Decimal('0.0')
    ticket_promedio = (ingresos / num_ventas) if num_ventas > 0 else Decimal('0.00')

    # Serie diaria
    por_dia_qs = (
        qs.values('pedido__fecha_pedido')
        .annotate(
            ingresos=Sum(expr_ingreso),
            costos=Sum(expr_costo),
            pedidos=Count('pedido_id', distinct=True),
        )
        .order_by('pedido__fecha_pedido')
    )
    serie_dias = [
        {
            'fecha': d['pedido__fecha_pedido'].strftime('%d/%m'),
            'ingresos': float(d['ingresos'] or 0),
            'ganancia': float((d['ingresos'] or 0) - (d['costos'] or 0)),
        }
        for d in por_dia_qs
    ]

    # Por categoría
    por_categoria = list(
        qs.values(nombre=F('producto__categoria__nombre'))
        .annotate(
            unidades=Sum('cantidad'),
            ingresos=Sum(expr_ingreso),
            costos=Sum(expr_costo),
        )
        .order_by('-ingresos')
    )
    for c in por_categoria:
        c['ganancia'] = (c['ingresos'] or Decimal('0.00')) - (c['costos'] or Decimal('0.00'))

    serie_categorias = [
        {'nombre': c['nombre'], 'ingresos': float(c['ingresos'] or 0)}
        for c in por_categoria
    ]

    # Auditoría por empleado
    por_empleado = list(
        qs.values(
            emp_id=F('pedido__empleado_id'),
            nombre=F('pedido__empleado__nombre'),
            apellido=F('pedido__empleado__apellido'),
            rol=F('pedido__empleado__rol'),
        )
        .annotate(
            ventas=Count('pedido_id', distinct=True),
            unidades=Sum('cantidad'),
            ingresos=Sum(expr_ingreso),
            costos=Sum(expr_costo),
        )
        .order_by('-ingresos')
    )
    for e in por_empleado:
        ing = e['ingresos'] or Decimal('0.00')
        cst = e['costos'] or Decimal('0.00')
        e['ganancia'] = ing - cst
        e['ticket_promedio'] = (ing / e['ventas']) if e['ventas'] else Decimal('0.00')

    # Top 10 productos
    top_productos = list(
        qs.values(
            codigo=F('producto__codigo'),
            nombre=F('producto__nombre'),
            categoria=F('producto__categoria__nombre'),
        )
        .annotate(
            unidades=Sum('cantidad'),
            ingresos=Sum(expr_ingreso),
            costos=Sum(expr_costo),
        )
        .order_by('-ingresos')[:10]
    )
    for p in top_productos:
        p['ganancia'] = (p['ingresos'] or Decimal('0.00')) - (p['costos'] or Decimal('0.00'))

    ultimos_detalles = qs.order_by('-pedido__fecha_pedido', '-pedido__hora_pedido', '-id')[:30]

    params_export = request.GET.urlencode()
    contexto = {
        **filtros,
        'ingresos': ingresos,
        'costos': costos,
        'ganancia': ganancia,
        'margen_pct': margen_pct,
        'unidades': unidades,
        'num_ventas': num_ventas,
        'ticket_promedio': ticket_promedio,
        'por_empleado': por_empleado,
        'por_categoria': por_categoria,
        'top_productos': top_productos,
        'ultimos_detalles': ultimos_detalles,
        'serie_dias_json': json.dumps(serie_dias),
        'serie_categorias_json': json.dumps(serie_categorias),
        'empleados': Empleado.objects.all().order_by('nombre', 'apellido'),
        'categorias': Categoria.objects.all().order_by('nombre'),
        'query_export': f"?{params_export}" if params_export else "",
    }
    return render(request, 'pedidos/auditoria.html', contexto)


def _estilizar_hoja(ws, formatos_columna=None):
    header_fill = PatternFill(start_color='0F172A', end_color='0F172A', fill_type='solid')
    header_font = Font(color='FFFFFF', bold=True)
    ws.freeze_panes = 'A2'

    for cell in ws[1]:
        cell.fill = header_fill
        cell.font = header_font
        cell.alignment = Alignment(horizontal='left', vertical='center')

    if formatos_columna:
        for col_idx, fmt in formatos_columna.items():
            for row in range(2, ws.max_row + 1):
                ws.cell(row=row, column=col_idx).number_format = fmt

    for col in ws.columns:
        col_letter = get_column_letter(col[0].column)
        max_len = max((len(str(c.value or '')) for c in col[:200]), default=10)
        ws.column_dimensions[col_letter].width = min(max(max_len + 3, 11), 38)


def construir_workbook_ventas(qs):
    wb = Workbook()

    # Hoja 1: Detalle_Ventas (tabla de hechos principal para Power BI)
    ws_det = wb.active
    ws_det.title = 'Detalle_Ventas'
    ws_det.append([
        'ID_Pedido',
        'Fecha',
        'Hora',
        'Anio_Mes',
        'Dia_Semana',
        'Cliente',
        'Empleado',
        'Rol_Empleado',
        'Codigo_SKU',
        'Producto',
        'Categoria',
        'Proveedor',
        'Cantidad',
        'Unidad',
        'Costo_Unitario',
        'Precio_Lista',
        'Precio_Venta_Unitario',
        'Ingreso_Total',
        'Costo_Total',
        'Ganancia_Bruta',
        'Margen_Pct',
    ])

    resumen_pedidos = {}
    detalles_ordenados = qs.order_by('pedido__fecha_pedido', 'pedido__hora_pedido', 'pedido_id', 'id')

    for d in detalles_ordenados:
        ped = d.pedido
        prod = d.producto
        cant = int(d.cantidad)
        costo_u = float(prod.precio_compra)
        precio_lista = float(prod.precio_venta)
        precio_u = float(d.precio_unitario)
        ingreso = round(cant * precio_u, 2)
        costo_tot = round(cant * costo_u, 2)
        ganancia = round(ingreso - costo_tot, 2)
        margen = round(ganancia / ingreso, 4) if ingreso > 0 else 0.0

        f_ped = ped.fecha_pedido
        ws_det.append([
            ped.id,
            f_ped,
            ped.hora_pedido,
            f_ped.strftime('%Y-%m'),
            DIAS_SEMANA[f_ped.weekday()],
            str(ped.cliente),
            str(ped.empleado),
            ped.empleado.get_rol_display(),
            prod.codigo or f"BOD-{prod.id:04d}",
            prod.nombre,
            prod.categoria.nombre,
            prod.proveedor.nombre if prod.proveedor else 'Sin proveedor',
            cant,
            prod.unidad_medida,
            costo_u,
            precio_lista,
            precio_u,
            ingreso,
            costo_tot,
            ganancia,
            margen,
        ])

        if ped.id not in resumen_pedidos:
            resumen_pedidos[ped.id] = {
                'id': ped.id,
                'fecha': f_ped,
                'hora': ped.hora_pedido,
                'cliente': str(ped.cliente),
                'empleado': str(ped.empleado),
                'lineas': 0,
                'unidades': 0,
                'ingreso': 0.0,
                'costo': 0.0,
            }
        rp = resumen_pedidos[ped.id]
        rp['lineas'] += 1
        rp['unidades'] += cant
        rp['ingreso'] = round(rp['ingreso'] + ingreso, 2)
        rp['costo'] = round(rp['costo'] + costo_tot, 2)

    _estilizar_hoja(ws_det, {
        2: 'yyyy-mm-dd',
        3: 'hh:mm:ss',
        15: '#,##0.00',
        16: '#,##0.00',
        17: '#,##0.00',
        18: '#,##0.00',
        19: '#,##0.00',
        20: '#,##0.00',
        21: '0.00%',
    })

    # Hoja 2: Resumen_Pedidos (cabecera de tickets)
    ws_ped = wb.create_sheet(title='Resumen_Pedidos')
    ws_ped.append([
        'ID_Pedido',
        'Fecha',
        'Hora',
        'Cliente',
        'Empleado',
        'Items_Distintos',
        'Unidades_Totales',
        'Total_Venta',
        'Costo_Total',
        'Ganancia_Bruta',
    ])
    for rp in resumen_pedidos.values():
        ws_ped.append([
            rp['id'],
            rp['fecha'],
            rp['hora'],
            rp['cliente'],
            rp['empleado'],
            rp['lineas'],
            rp['unidades'],
            rp['ingreso'],
            rp['costo'],
            round(rp['ingreso'] - rp['costo'], 2),
        ])
    _estilizar_hoja(ws_ped, {
        2: 'yyyy-mm-dd',
        3: 'hh:mm:ss',
        8: '#,##0.00',
        9: '#,##0.00',
        10: '#,##0.00',
    })

    # Hoja 3: Inventario_Actual (dimensión de productos y valorización)
    ws_inv = wb.create_sheet(title='Inventario_Actual')
    ws_inv.append([
        'Codigo_SKU',
        'Producto',
        'Categoria',
        'Proveedor',
        'Stock_Actual',
        'Unidad',
        'Costo_Compra',
        'Precio_Venta',
        'Valor_Stock_Costo',
        'Valor_Stock_Venta',
    ])
    for p in Producto.objects.select_related('categoria', 'proveedor').order_by('codigo'):
        c_comp = float(p.precio_compra)
        p_vent = float(p.precio_venta)
        ws_inv.append([
            p.codigo or f"BOD-{p.id:04d}",
            p.nombre,
            p.categoria.nombre,
            p.proveedor.nombre if p.proveedor else 'Sin proveedor',
            int(p.stock),
            p.unidad_medida,
            c_comp,
            p_vent,
            round(p.stock * c_comp, 2),
            round(p.stock * p_vent, 2),
        ])
    _estilizar_hoja(ws_inv, {
        7: '#,##0.00',
        8: '#,##0.00',
        9: '#,##0.00',
        10: '#,##0.00',
    })

    return wb


@rol_requerido(Empleado.ROL_ADMIN)
def exportar_ventas_excel(request):
    qs, _ = _filtrar_detalles(request)
    wb = construir_workbook_ventas(qs)

    buffer = io.BytesIO()
    wb.save(buffer)
    buffer.seek(0)

    response = HttpResponse(
        buffer.getvalue(),
        content_type='application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
    )
    response['Content-Disposition'] = 'attachment; filename="ventas_bodega_powerbi.xlsx"'
    return response
