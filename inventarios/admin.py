from django.contrib import admin
from .models import (
    Categoria,
    Cliente,
    DescuentoPorVolumen,
    DescuentoTemporal,
    DetallePedido,
    Empleado,
    Entrada,
    Factura,
    Pedido,
    Producto,
    Promocion,
    Proveedor,
    Salida,
)


class DetallePedidoInline(admin.TabularInline):
    model = DetallePedido
    extra = 1


@admin.register(Producto)
class ProductoAdmin(admin.ModelAdmin):
    list_display = ('codigo', 'nombre', 'categoria', 'proveedor', 'precio_compra', 'precio_venta', 'descuento', 'stock', 'unidad_medida')
    list_filter = ('categoria', 'proveedor')
    search_fields = ('codigo', 'nombre', 'descripcion', 'proveedor__nombre')


@admin.register(Categoria)
class CategoriaAdmin(admin.ModelAdmin):
    list_display = ('id', 'nombre', 'descripcion')
    search_fields = ('nombre',)


@admin.register(Proveedor)
class ProveedorAdmin(admin.ModelAdmin):
    list_display = ('nombre', 'telefono', 'email', 'direccion')
    search_fields = ('nombre', 'email')


@admin.register(Entrada)
class EntradaAdmin(admin.ModelAdmin):
    list_display = ('fecha', 'proveedor', 'producto', 'cantidad', 'costo_unitario')
    list_filter = ('proveedor', 'fecha')
    search_fields = ('producto__nombre', 'proveedor__nombre')


@admin.register(Pedido)
class PedidoAdmin(admin.ModelAdmin):
    list_display = ('id', 'fecha_pedido', 'hora_pedido', 'cliente', 'empleado', 'total')
    list_filter = ('fecha_pedido',)
    search_fields = ('cliente__nombre', 'cliente__apellido', 'empleado__nombre')
    readonly_fields = ('total',)
    inlines = [DetallePedidoInline]


@admin.register(Cliente)
class ClienteAdmin(admin.ModelAdmin):
    list_display = ('nombre', 'apellido', 'telefono', 'email', 'direccion')
    search_fields = ('nombre', 'apellido', 'email', 'telefono')


@admin.register(Empleado)
class EmpleadoAdmin(admin.ModelAdmin):
    list_display = ('nombre', 'apellido', 'rol', 'usuario', 'telefono', 'email', 'salario')
    list_filter = ('rol',)
    search_fields = ('nombre', 'apellido', 'email', 'usuario__username')


admin.site.register([
    DescuentoPorVolumen,
    DescuentoTemporal,
    Factura,
    Promocion,
    Salida,
])
