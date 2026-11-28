import json
from django.contrib import messages
from django.contrib.auth.decorators import login_required
from django.core.exceptions import ValidationError
from django.core.paginator import Paginator
from django.db import transaction
from django.db.models import Q, Count
from django.shortcuts import render, get_object_or_404, redirect
from django.urls import reverse
from django.utils import timezone
from .models import (
    Producto,
    Cliente,
    Pedido,
    DetallePedido,
    Empleado,
    Categoria,
    Proveedor,
    Entrada,
)
from .forms import (
    ProductoForm,
    ClienteForm,
    PedidoForm,
    DetallePedidoForm,
    EmpleadoForm,
    CategoriaForm,
    ProveedorForm,
    EntradaForm,
)
from .permisos import rol_requerido, obtener_rol_usuario
from .auditoria import auditoria_ventas, exportar_ventas_excel

UMBRAL_STOCK_BAJO = 5
ITEMS_POR_PAGINA = 25


def _query_sin_page(request):
    params = request.GET.copy()
    params.pop('page', None)
    codificado = params.urlencode()
    return f"&{codificado}" if codificado else ""


@login_required
def inicio(request):
    rol = obtener_rol_usuario(request.user)
    resumen_prod = Producto.objects.aggregate(
        total=Count('id'),
        bajo_stock=Count('id', filter=Q(stock__lte=UMBRAL_STOCK_BAJO)),
    )
    contexto = {
        'total_productos': resumen_prod['total'],
        'total_stock_bajo': resumen_prod['bajo_stock'],
        'umbral_stock_bajo': UMBRAL_STOCK_BAJO,
    }

    if rol in (Empleado.ROL_ADMIN, Empleado.ROL_ALMACEN):
        contexto['total_categorias'] = Categoria.objects.count()
        contexto['total_proveedores'] = Proveedor.objects.count()
        contexto['productos_stock_bajo'] = (
            Producto.objects.select_related('categoria', 'proveedor')
            .filter(stock__lte=UMBRAL_STOCK_BAJO)
            .order_by('stock', 'nombre')[:10]
        )
        contexto['productos_recientes'] = (
            Producto.objects.select_related('categoria', 'proveedor').order_by('-id')[:5]
        )

    if rol in (Empleado.ROL_ADMIN, Empleado.ROL_CAJERO):
        contexto['total_clientes'] = Cliente.objects.count()
        contexto['total_pedidos'] = Pedido.objects.count()
        contexto['pedidos_recientes'] = (
            Pedido.objects.select_related('cliente', 'empleado')
            .order_by('-fecha_pedido', '-hora_pedido', '-id')[:6]
        )

    if rol == Empleado.ROL_ADMIN:
        contexto['total_empleados'] = Empleado.objects.count()

    return render(request, 'inicio.html', contexto)


# --- Venta Rápida en 1 paso (POS / Caja) ---
@rol_requerido(Empleado.ROL_ADMIN, Empleado.ROL_CAJERO)
def venta_rapida(request):
    if request.method == 'POST':
        cliente_id = request.POST.get('cliente')
        empleado_id = request.POST.get('empleado')
        prod_ids = request.POST.getlist('producto_id')
        cantidades = request.POST.getlist('cantidad')

        acumulado_por_prod = {}
        for pid, cant in zip(prod_ids, cantidades):
            if pid and pid.isdigit() and cant and cant.isdigit() and int(cant) > 0:
                p_int = int(pid)
                c_int = int(cant)
                acumulado_por_prod[p_int] = acumulado_por_prod.get(p_int, 0) + c_int

        items_limpios = list(acumulado_por_prod.items())

        if not cliente_id or not empleado_id:
            messages.error(request, 'Selecciona un cliente y el empleado que atiende.')
        elif not items_limpios:
            messages.error(request, 'Agrega al menos un producto con cantidad válida al carrito.')
        else:
            try:
                with transaction.atomic():
                    cliente = get_object_or_404(Cliente, pk=int(cliente_id))
                    empleado = get_object_or_404(Empleado, pk=int(empleado_id))
                    pedido = Pedido.objects.create(cliente=cliente, empleado=empleado)
                    for p_int, c_int in items_limpios:
                        det = DetallePedido(pedido=pedido, producto_id=p_int, cantidad=c_int)
                        det.full_clean()
                        det.save()
                pedido.refresh_from_db()
                messages.success(request, f'Venta #{pedido.id} registrada (S/ {pedido.total}).')
                return redirect('detalle_pedido', pk=pedido.id)
            except ValidationError as exc:
                mensajes_err = '; '.join(exc.messages) if hasattr(exc, 'messages') else str(exc)
                messages.error(request, f'No se pudo completar la venta: {mensajes_err}')

    hoy = timezone.localdate()
    productos_qs = (
        Producto.objects.select_related('categoria')
        .prefetch_related('descuentos_volumen')
        .filter(stock__gt=0)
        .order_by('nombre')
    )
    catalogo_js = []
    for p in productos_qs:
        niveles_vol = [
            {'min': dv.cantidad_minima, 'pct': float(dv.descuento)}
            for dv in p.descuentos_volumen.all()
            if dv.cantidad_minima and dv.descuento is not None
        ]
        catalogo_js.append({
            'id': p.id,
            'codigo': p.codigo or f"BOD-{p.id:04d}",
            'nombre': p.nombre,
            'unidad': p.unidad_medida,
            'stock': p.stock,
            'precio_base': float(p.precio_venta),
            'pct_base': float(p.calcular_descuento_aplicable(cantidad=1, fecha=hoy)),
            'volumen': niveles_vol,
        })

    perfil = getattr(request.user, 'perfil_empleado', None)
    contexto = {
        'clientes': Cliente.objects.all().order_by('nombre', 'apellido'),
        'empleados': Empleado.objects.all().order_by('nombre', 'apellido'),
        'empleado_actual_id': perfil.id if perfil else None,
        'catalogo_json': json.dumps(catalogo_js),
    }
    return render(request, 'pedidos/venta_rapida.html', contexto)


# --- Categorías (Almacén y Admin) ---
@rol_requerido(Empleado.ROL_ADMIN, Empleado.ROL_ALMACEN)
def ver_categorias(request):
    q = request.GET.get('q', '').strip()
    categorias = Categoria.objects.all().order_by('nombre')
    if q:
        categorias = categorias.filter(Q(nombre__icontains=q) | Q(descripcion__icontains=q))
    return render(request, 'categorias/lista_categorias.html', {'categorias': categorias, 'q': q})


@rol_requerido(Empleado.ROL_ADMIN, Empleado.ROL_ALMACEN)
def agregar_categoria(request):
    if request.method == 'POST':
        form = CategoriaForm(request.POST)
        if form.is_valid():
            form.save()
            messages.success(request, 'Categoría creada correctamente.')
            return redirect('ver_categorias')
    else:
        form = CategoriaForm()
    return render(request, 'categorias/agregar_categoria.html', {'form': form, 'editando': False})


@rol_requerido(Empleado.ROL_ADMIN, Empleado.ROL_ALMACEN)
def editar_categoria(request, pk):
    categoria = get_object_or_404(Categoria, pk=pk)
    if request.method == 'POST':
        form = CategoriaForm(request.POST, instance=categoria)
        if form.is_valid():
            form.save()
            messages.success(request, 'Categoría actualizada correctamente.')
            return redirect('ver_categorias')
    else:
        form = CategoriaForm(instance=categoria)
    return render(request, 'categorias/agregar_categoria.html', {
        'form': form,
        'editando': True,
        'objeto': categoria,
    })


@rol_requerido(Empleado.ROL_ADMIN, Empleado.ROL_ALMACEN)
def eliminar_categoria(request, pk):
    categoria = get_object_or_404(Categoria, pk=pk)
    if request.method == 'POST':
        nombre = str(categoria)
        categoria.delete()
        messages.success(request, f'Categoría "{nombre}" eliminada.')
        return redirect('ver_categorias')
    return render(request, 'confirmar_eliminar.html', {
        'tipo': 'Categoría',
        'objeto': categoria,
        'aviso_extra': 'Al eliminar esta categoría también se eliminarán los productos asociados a ella.',
        'url_cancelar': reverse('ver_categorias'),
    })


# --- Proveedores (Almacén y Admin) ---
@rol_requerido(Empleado.ROL_ADMIN, Empleado.ROL_ALMACEN)
def ver_proveedores(request):
    q = request.GET.get('q', '').strip()
    proveedores = Proveedor.objects.annotate(num_productos=Count('productos')).order_by('nombre')
    if q:
        proveedores = proveedores.filter(
            Q(nombre__icontains=q) | Q(email__icontains=q) | Q(telefono__icontains=q)
        )
    return render(request, 'proveedores/lista_proveedores.html', {'proveedores': proveedores, 'q': q})


@rol_requerido(Empleado.ROL_ADMIN, Empleado.ROL_ALMACEN)
def agregar_proveedor(request):
    if request.method == 'POST':
        form = ProveedorForm(request.POST)
        if form.is_valid():
            form.save()
            messages.success(request, 'Proveedor registrado correctamente.')
            return redirect('ver_proveedores')
    else:
        form = ProveedorForm()
    return render(request, 'proveedores/agregar_proveedor.html', {'form': form, 'editando': False})


@rol_requerido(Empleado.ROL_ADMIN, Empleado.ROL_ALMACEN)
def editar_proveedor(request, pk):
    proveedor = get_object_or_404(Proveedor, pk=pk)
    if request.method == 'POST':
        form = ProveedorForm(request.POST, instance=proveedor)
        if form.is_valid():
            form.save()
            messages.success(request, f'Proveedor "{proveedor.nombre}" actualizado.')
            return redirect('ver_proveedores')
    else:
        form = ProveedorForm(instance=proveedor)
    return render(request, 'proveedores/agregar_proveedor.html', {
        'form': form,
        'editando': True,
        'objeto': proveedor,
    })


@rol_requerido(Empleado.ROL_ADMIN, Empleado.ROL_ALMACEN)
def eliminar_proveedor(request, pk):
    proveedor = get_object_or_404(Proveedor, pk=pk)
    if request.method == 'POST':
        nombre = proveedor.nombre
        proveedor.delete()
        messages.success(request, f'Proveedor "{nombre}" eliminado.')
        return redirect('ver_proveedores')
    return render(request, 'confirmar_eliminar.html', {
        'tipo': 'Proveedor',
        'objeto': proveedor,
        'url_cancelar': reverse('ver_proveedores'),
    })


# --- Entradas de mercadería (Almacén y Admin) ---
@rol_requerido(Empleado.ROL_ADMIN, Empleado.ROL_ALMACEN)
def ver_entradas(request):
    q = request.GET.get('q', '').strip()
    entradas_qs = Entrada.objects.select_related('proveedor', 'producto').all().order_by('-fecha', '-id')
    if q:
        entradas_qs = entradas_qs.filter(
            Q(producto__nombre__icontains=q)
            | Q(producto__codigo__icontains=q)
            | Q(proveedor__nombre__icontains=q)
        )
    paginator = Paginator(entradas_qs, ITEMS_POR_PAGINA)
    page_obj = paginator.get_page(request.GET.get('page'))
    return render(request, 'entradas/lista_entradas.html', {
        'entradas': page_obj,
        'page_obj': page_obj,
        'extra_query': _query_sin_page(request),
        'q': q,
    })


@rol_requerido(Empleado.ROL_ADMIN, Empleado.ROL_ALMACEN)
def agregar_entrada(request):
    producto_pre = request.GET.get('producto')
    if request.method == 'POST':
        form = EntradaForm(request.POST)
        if form.is_valid():
            form.save()
            messages.success(request, 'Entrada registrada.')
            return redirect('ver_entradas')
    else:
        initial = {'producto': producto_pre} if producto_pre and producto_pre.isdigit() else {}
        form = EntradaForm(initial=initial)
    return render(request, 'entradas/agregar_entrada.html', {'form': form})


@rol_requerido(Empleado.ROL_ADMIN, Empleado.ROL_ALMACEN)
def eliminar_entrada(request, pk):
    entrada = get_object_or_404(Entrada, pk=pk)
    if request.method == 'POST':
        desc = str(entrada)
        entrada.delete()
        messages.success(request, f'{desc} revertida y stock ajustado.')
        return redirect('ver_entradas')
    return render(request, 'confirmar_eliminar.html', {
        'tipo': 'Entrada de mercadería',
        'objeto': entrada,
        'aviso_extra': f'Se descontarán {entrada.cantidad} unidades del stock de "{entrada.producto.nombre}".',
        'url_cancelar': reverse('ver_entradas'),
    })


# --- Productos (Consulta todos; agregar/editar/eliminar solo Almacén y Admin) ---
@login_required
def ver_productos(request):
    q = request.GET.get('q', '').strip()
    categoria_id = request.GET.get('categoria', '').strip()
    proveedor_id = request.GET.get('proveedor', '').strip()
    bajo_stock = request.GET.get('bajo_stock', '') == '1'

    productos_qs = Producto.objects.select_related('categoria', 'proveedor').all().order_by('nombre')
    if q:
        productos_qs = productos_qs.filter(
            Q(codigo__icontains=q)
            | Q(nombre__icontains=q)
            | Q(descripcion__icontains=q)
            | Q(categoria__nombre__icontains=q)
            | Q(proveedor__nombre__icontains=q)
        )
    if categoria_id.isdigit():
        productos_qs = productos_qs.filter(categoria_id=int(categoria_id))
    if proveedor_id.isdigit():
        productos_qs = productos_qs.filter(proveedor_id=int(proveedor_id))
    if bajo_stock:
        productos_qs = productos_qs.filter(stock__lte=UMBRAL_STOCK_BAJO)

    paginator = Paginator(productos_qs, ITEMS_POR_PAGINA)
    page_obj = paginator.get_page(request.GET.get('page'))

    contexto = {
        'productos': page_obj,
        'page_obj': page_obj,
        'extra_query': _query_sin_page(request),
        'categorias': Categoria.objects.all().order_by('nombre'),
        'proveedores': Proveedor.objects.all().order_by('nombre'),
        'q': q,
        'categoria_seleccionada': categoria_id,
        'proveedor_seleccionado': proveedor_id,
        'bajo_stock': bajo_stock,
        'umbral_stock_bajo': UMBRAL_STOCK_BAJO,
        'total_bajo_stock': Producto.objects.filter(stock__lte=UMBRAL_STOCK_BAJO).count(),
    }
    return render(request, 'productos/lista_productos.html', contexto)


@rol_requerido(Empleado.ROL_ADMIN, Empleado.ROL_ALMACEN)
def agregar_producto(request):
    if request.method == 'POST':
        form = ProductoForm(request.POST)
        if form.is_valid():
            prod = form.save()
            messages.success(request, f'Producto [{prod.codigo}] "{prod.nombre}" registrado.')
            return redirect('ver_productos')
    else:
        form = ProductoForm()
    return render(request, 'productos/agregar_producto.html', {'form': form, 'editando': False})


@rol_requerido(Empleado.ROL_ADMIN, Empleado.ROL_ALMACEN)
def editar_producto(request, pk):
    producto = get_object_or_404(Producto, pk=pk)
    if request.method == 'POST':
        form = ProductoForm(request.POST, instance=producto)
        if form.is_valid():
            form.save()
            messages.success(request, f'Producto "{producto.nombre}" actualizado.')
            return redirect('ver_productos')
    else:
        form = ProductoForm(instance=producto)
    return render(request, 'productos/agregar_producto.html', {
        'form': form,
        'editando': True,
        'objeto': producto,
    })


@rol_requerido(Empleado.ROL_ADMIN, Empleado.ROL_ALMACEN)
def eliminar_producto(request, pk):
    producto = get_object_or_404(Producto, pk=pk)
    if request.method == 'POST':
        nombre = producto.nombre
        try:
            producto.delete()
            messages.success(request, f'Producto "{nombre}" eliminado.')
        except Exception:
            messages.error(request, f'No se puede eliminar "{nombre}" porque tiene pedidos asociados.')
        return redirect('ver_productos')
    return render(request, 'confirmar_eliminar.html', {
        'tipo': 'Producto',
        'objeto': producto,
        'url_cancelar': reverse('ver_productos'),
    })


# --- Clientes (Cajero y Admin) ---
@rol_requerido(Empleado.ROL_ADMIN, Empleado.ROL_CAJERO)
def ver_clientes(request):
    q = request.GET.get('q', '').strip()
    clientes = Cliente.objects.all().order_by('nombre', 'apellido')
    if q:
        clientes = clientes.filter(
            Q(nombre__icontains=q)
            | Q(apellido__icontains=q)
            | Q(telefono__icontains=q)
            | Q(email__icontains=q)
        )
    return render(request, 'clientes/lista_clientes.html', {'clientes': clientes, 'q': q})


@rol_requerido(Empleado.ROL_ADMIN, Empleado.ROL_CAJERO)
def agregar_cliente(request):
    if request.method == 'POST':
        form = ClienteForm(request.POST)
        if form.is_valid():
            form.save()
            messages.success(request, 'Cliente registrado correctamente.')
            return redirect('ver_clientes')
    else:
        form = ClienteForm()
    return render(request, 'clientes/agregar_cliente.html', {'form': form, 'editando': False})


@rol_requerido(Empleado.ROL_ADMIN, Empleado.ROL_CAJERO)
def editar_cliente(request, pk):
    cliente = get_object_or_404(Cliente, pk=pk)
    if request.method == 'POST':
        form = ClienteForm(request.POST, instance=cliente)
        if form.is_valid():
            form.save()
            messages.success(request, f'Cliente "{cliente}" actualizado.')
            return redirect('ver_clientes')
    else:
        form = ClienteForm(instance=cliente)
    return render(request, 'clientes/agregar_cliente.html', {
        'form': form,
        'editando': True,
        'objeto': cliente,
    })


@rol_requerido(Empleado.ROL_ADMIN, Empleado.ROL_CAJERO)
def eliminar_cliente(request, pk):
    cliente = get_object_or_404(Cliente, pk=pk)
    if request.method == 'POST':
        nombre = str(cliente)
        cliente.delete()
        messages.success(request, f'Cliente "{nombre}" eliminado.')
        return redirect('ver_clientes')
    return render(request, 'confirmar_eliminar.html', {
        'tipo': 'Cliente',
        'objeto': cliente,
        'url_cancelar': reverse('ver_clientes'),
    })


# --- Pedidos (Cajero y Admin) ---
@rol_requerido(Empleado.ROL_ADMIN, Empleado.ROL_CAJERO)
def ver_pedidos(request):
    q = request.GET.get('q', '').strip()
    pedidos_qs = Pedido.objects.select_related('cliente', 'empleado').all().order_by('-fecha_pedido', '-hora_pedido', '-id')
    if q:
        pedidos_qs = pedidos_qs.filter(
            Q(cliente__nombre__icontains=q)
            | Q(cliente__apellido__icontains=q)
            | Q(empleado__nombre__icontains=q)
            | Q(empleado__apellido__icontains=q)
        )
    paginator = Paginator(pedidos_qs, ITEMS_POR_PAGINA)
    page_obj = paginator.get_page(request.GET.get('page'))
    return render(request, 'pedidos/lista_pedidos.html', {
        'pedidos': page_obj,
        'page_obj': page_obj,
        'extra_query': _query_sin_page(request),
        'q': q,
    })


@rol_requerido(Empleado.ROL_ADMIN, Empleado.ROL_CAJERO)
def agregar_pedido(request):
    if request.method == 'POST':
        form = PedidoForm(request.POST)
        if form.is_valid():
            pedido = form.save()
            messages.success(request, f'Pedido #{pedido.id} creado. Agrega ahora los productos del pedido.')
            return redirect('detalle_pedido', pk=pedido.id)
    else:
        perfil = getattr(request.user, 'perfil_empleado', None)
        initial = {'empleado': perfil.id} if perfil else {}
        form = PedidoForm(initial=initial)
    return render(request, 'pedidos/agregar_pedido.html', {'form': form, 'editando': False})


@rol_requerido(Empleado.ROL_ADMIN, Empleado.ROL_CAJERO)
def detalle_pedido(request, pk):
    pedido = get_object_or_404(Pedido.objects.select_related('cliente', 'empleado'), pk=pk)
    if request.method == 'POST':
        detalle_instancia = DetallePedido(pedido=pedido)
        form = DetallePedidoForm(request.POST, instance=detalle_instancia)
        if form.is_valid():
            form.save()
            messages.success(request, 'Producto agregado al pedido.')
            return redirect('detalle_pedido', pk=pedido.id)
    else:
        form = DetallePedidoForm()

    detalles = pedido.detalles.select_related('producto').all()
    return render(request, 'pedidos/detalle_pedido.html', {
        'pedido': pedido,
        'detalles': detalles,
        'form': form,
    })


@rol_requerido(Empleado.ROL_ADMIN, Empleado.ROL_CAJERO)
def eliminar_detalle_pedido(request, detalle_pk):
    detalle = get_object_or_404(DetallePedido.objects.select_related('producto', 'pedido'), pk=detalle_pk)
    pedido_id = detalle.pedido_id
    if request.method == 'POST':
        prod_nombre = detalle.producto.nombre
        cant = detalle.cantidad
        detalle.delete()
        messages.success(request, f'Se quitó "{prod_nombre}" y se devolvieron {cant} unidades al stock.')
        return redirect('detalle_pedido', pk=pedido_id)
    return render(request, 'confirmar_eliminar.html', {
        'tipo': 'Ítem del pedido',
        'objeto': detalle,
        'aviso_extra': f'Se devolverán {detalle.cantidad} unidades al stock de "{detalle.producto.nombre}".',
        'url_cancelar': reverse('detalle_pedido', kwargs={'pk': pedido_id}),
    })


@rol_requerido(Empleado.ROL_ADMIN, Empleado.ROL_CAJERO)
def editar_pedido(request, pk):
    pedido = get_object_or_404(Pedido, pk=pk)
    if request.method == 'POST':
        form = PedidoForm(request.POST, instance=pedido)
        if form.is_valid():
            form.save()
            messages.success(request, f'Datos del pedido #{pedido.id} actualizados.')
            return redirect('detalle_pedido', pk=pedido.id)
    else:
        form = PedidoForm(instance=pedido)
    return render(request, 'pedidos/agregar_pedido.html', {
        'form': form,
        'editando': True,
        'objeto': pedido,
    })


@rol_requerido(Empleado.ROL_ADMIN, Empleado.ROL_CAJERO)
def eliminar_pedido(request, pk):
    pedido = get_object_or_404(Pedido, pk=pk)
    if request.method == 'POST':
        pid = pedido.id
        pedido.delete()
        messages.success(request, f'Pedido #{pid} eliminado y stock restituido.')
        return redirect('ver_pedidos')
    return render(request, 'confirmar_eliminar.html', {
        'tipo': 'Pedido',
        'objeto': pedido,
        'aviso_extra': 'Al eliminar el pedido se devolverán al stock todos los productos incluidos en él.',
        'url_cancelar': reverse('ver_pedidos'),
    })


# --- Empleados (Solo Administrador) ---
@rol_requerido(Empleado.ROL_ADMIN)
def ver_empleados(request):
    q = request.GET.get('q', '').strip()
    empleados = Empleado.objects.select_related('usuario').all().order_by('nombre', 'apellido')
    if q:
        empleados = empleados.filter(
            Q(nombre__icontains=q)
            | Q(apellido__icontains=q)
            | Q(rol__icontains=q)
            | Q(email__icontains=q)
            | Q(usuario__username__icontains=q)
        )
    return render(request, 'empleados/lista_empleados.html', {'empleados': empleados, 'q': q})


@rol_requerido(Empleado.ROL_ADMIN)
def agregar_empleado(request):
    if request.method == 'POST':
        form = EmpleadoForm(request.POST)
        if form.is_valid():
            emp = form.save()
            messages.success(request, f'Empleado "{emp}" ({emp.get_rol_display()}) registrado.')
            return redirect('ver_empleados')
    else:
        form = EmpleadoForm()
    return render(request, 'empleados/agregar_empleado.html', {'form': form, 'editando': False})


@rol_requerido(Empleado.ROL_ADMIN)
def editar_empleado(request, pk):
    empleado = get_object_or_404(Empleado, pk=pk)
    if request.method == 'POST':
        form = EmpleadoForm(request.POST, instance=empleado)
        if form.is_valid():
            form.save()
            messages.success(request, f'Empleado "{empleado}" actualizado.')
            return redirect('ver_empleados')
    else:
        form = EmpleadoForm(instance=empleado)
    return render(request, 'empleados/agregar_empleado.html', {
        'form': form,
        'editando': True,
        'objeto': empleado,
    })


@rol_requerido(Empleado.ROL_ADMIN)
def eliminar_empleado(request, pk):
    empleado = get_object_or_404(Empleado, pk=pk)
    if request.method == 'POST':
        nombre = str(empleado)
        empleado.delete()
        messages.success(request, f'Empleado "{nombre}" eliminado.')
        return redirect('ver_empleados')
    return render(request, 'confirmar_eliminar.html', {
        'tipo': 'Empleado',
        'objeto': empleado,
        'url_cancelar': reverse('ver_empleados'),
    })
