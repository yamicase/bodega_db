from decimal import Decimal, ROUND_HALF_UP
from django.conf import settings
from django.core.exceptions import ValidationError
from django.core.validators import MinValueValidator, MaxValueValidator
from django.db import models, transaction
from django.db.models import Sum, F, Q, DecimalField, ExpressionWrapper
from django.utils import timezone


def hora_actual():
    return timezone.localtime().time().replace(microsecond=0)


class Categoria(models.Model):
    nombre = models.CharField(max_length=100, db_index=True)
    descripcion = models.TextField()

    class Meta:
        verbose_name = 'Categoría'
        verbose_name_plural = 'Categorías'

    def __str__(self):
        return self.nombre


class Proveedor(models.Model):
    nombre = models.CharField(max_length=100, db_index=True)
    direccion = models.TextField()
    telefono = models.CharField(max_length=20, null=True, blank=True)
    email = models.EmailField(null=True, blank=True)

    class Meta:
        verbose_name = 'Proveedor'
        verbose_name_plural = 'Proveedores'

    def __str__(self):
        return self.nombre


class Producto(models.Model):
    codigo = models.CharField(
        max_length=30,
        unique=True,
        null=True,
        blank=True,
        db_index=True,
    )
    nombre = models.CharField(max_length=100, db_index=True)
    descripcion = models.TextField()
    precio_compra = models.DecimalField(
        max_digits=10,
        decimal_places=2,
        validators=[MinValueValidator(Decimal('0.00'))],
    )
    precio_venta = models.DecimalField(
        max_digits=10,
        decimal_places=2,
        validators=[MinValueValidator(Decimal('0.00'))],
    )
    stock = models.PositiveIntegerField(default=0, db_index=True)
    unidad_medida = models.CharField(max_length=50, default='und')
    descuento = models.DecimalField(
        max_digits=5,
        decimal_places=2,
        default=Decimal('0.00'),
        validators=[MinValueValidator(Decimal('0.00')), MaxValueValidator(Decimal('100.00'))],
    )
    categoria = models.ForeignKey('Categoria', on_delete=models.CASCADE)
    proveedor = models.ForeignKey(
        'Proveedor',
        on_delete=models.SET_NULL,
        null=True,
        blank=True,
        related_name='productos',
    )

    class Meta:
        verbose_name = 'Producto'
        verbose_name_plural = 'Productos'
        indexes = [
            models.Index(fields=['stock', 'nombre'], name='idx_prod_stock_nombre'),
            models.Index(fields=['categoria', 'stock'], name='idx_prod_cat_stock'),
        ]

    @property
    def precio_final(self):
        return self.calcular_precio_unitario(cantidad=1)

    def calcular_descuento_aplicable(self, cantidad=1, fecha=None):
        fecha = fecha or timezone.localdate()
        mejor_pct = self.descuento or Decimal('0.00')

        # Promoción activa por categoría
        promo_cat = (
            Promocion.objects.filter(categoria_id=self.categoria_id)
            .filter(Q(fecha_inicio__isnull=True) | Q(fecha_inicio__lte=fecha))
            .filter(Q(fecha_fin__isnull=True) | Q(fecha_fin__gte=fecha))
            .order_by('-descuento')
            .values_list('descuento', flat=True)
            .first()
        )
        if promo_cat and promo_cat > mejor_pct:
            mejor_pct = promo_cat

        # Descuento temporal global activo
        desc_temp = (
            DescuentoTemporal.objects.filter(Q(fecha_inicio__isnull=True) | Q(fecha_inicio__lte=fecha))
            .filter(Q(fecha_fin__isnull=True) | Q(fecha_fin__gte=fecha))
            .order_by('-descuento')
            .values_list('descuento', flat=True)
            .first()
        )
        if desc_temp and desc_temp > mejor_pct:
            mejor_pct = desc_temp

        # Descuento por volumen según cantidad llevada
        if self.pk and cantidad and cantidad > 0:
            desc_vol = (
                DescuentoPorVolumen.objects.filter(
                    producto_id=self.pk,
                    cantidad_minima__isnull=False,
                    cantidad_minima__lte=cantidad,
                    descuento__isnull=False,
                )
                .order_by('-descuento')
                .values_list('descuento', flat=True)
                .first()
            )
            if desc_vol and desc_vol > mejor_pct:
                mejor_pct = desc_vol

        return min(Decimal('100.00'), mejor_pct)

    def calcular_precio_unitario(self, cantidad=1, fecha=None):
        pct = self.calcular_descuento_aplicable(cantidad=cantidad, fecha=fecha)
        factor = (Decimal('100.00') - pct) / Decimal('100.00')
        return (self.precio_venta * factor).quantize(Decimal('0.01'), rounding=ROUND_HALF_UP)

    def save(self, *args, **kwargs):
        if self.codigo == '':
            self.codigo = None
        super().save(*args, **kwargs)
        if not self.codigo and self.pk:
            self.codigo = f"BOD-{self.pk:04d}"
            Producto.objects.filter(pk=self.pk).update(codigo=self.codigo)

    def __str__(self):
        pref = f"[{self.codigo}] " if self.codigo else ""
        return f"{pref}{self.nombre} (Stock: {self.stock} {self.unidad_medida})"


class Cliente(models.Model):
    nombre = models.CharField(max_length=100, db_index=True)
    apellido = models.CharField(max_length=100, db_index=True)
    telefono = models.CharField(max_length=15, null=True, blank=True)
    email = models.EmailField(null=True, blank=True)
    direccion = models.CharField(max_length=255, null=True, blank=True)

    class Meta:
        verbose_name = 'Cliente'
        verbose_name_plural = 'Clientes'

    def __str__(self):
        return f"{self.nombre} {self.apellido}"


class Empleado(models.Model):
    ROL_ADMIN = 'ADMIN'
    ROL_CAJERO = 'CAJERO'
    ROL_ALMACEN = 'ALMACEN'
    ROLES_OPCIONES = [
        (ROL_ADMIN, 'Administrador'),
        (ROL_CAJERO, 'Cajero'),
        (ROL_ALMACEN, 'Almacén'),
    ]

    usuario = models.OneToOneField(
        settings.AUTH_USER_MODEL,
        on_delete=models.SET_NULL,
        null=True,
        blank=True,
        related_name='perfil_empleado',
    )
    nombre = models.CharField(max_length=100)
    apellido = models.CharField(max_length=100)
    telefono = models.CharField(max_length=15, null=True, blank=True)
    email = models.EmailField(null=True, blank=True)
    rol = models.CharField(max_length=20, choices=ROLES_OPCIONES, default=ROL_CAJERO)
    salario = models.DecimalField(
        max_digits=10,
        decimal_places=2,
        null=True,
        blank=True,
        validators=[MinValueValidator(Decimal('0.00'))],
    )
    fecha_contratacion = models.DateField(null=True, blank=True)

    class Meta:
        verbose_name = 'Empleado'
        verbose_name_plural = 'Empleados'

    def __str__(self):
        return f"{self.nombre} {self.apellido}"


class Pedido(models.Model):
    fecha_pedido = models.DateField(default=timezone.localdate, db_index=True)
    hora_pedido = models.TimeField(default=hora_actual)
    total = models.DecimalField(
        max_digits=10,
        decimal_places=2,
        default=Decimal('0.00'),
        editable=False,
    )
    cliente = models.ForeignKey('Cliente', on_delete=models.CASCADE)
    empleado = models.ForeignKey('Empleado', on_delete=models.CASCADE)

    class Meta:
        verbose_name = 'Pedido'
        verbose_name_plural = 'Pedidos'
        indexes = [
            models.Index(fields=['-fecha_pedido', '-hora_pedido'], name='idx_pedido_fecha_hora'),
        ]

    def recalcular_total(self):
        expr = ExpressionWrapper(
            F('cantidad') * F('precio_unitario'),
            output_field=DecimalField(max_digits=12, decimal_places=2),
        )
        suma = self.detalles.aggregate(s=Sum(expr))['s'] or Decimal('0.00')
        self.total = suma.quantize(Decimal('0.01'), rounding=ROUND_HALF_UP)
        Pedido.objects.filter(pk=self.pk).update(total=self.total)

    def delete(self, *args, **kwargs):
        with transaction.atomic():
            for det in self.detalles.select_related('producto').all():
                prod = Producto.objects.select_for_update().get(pk=det.producto_id)
                prod.stock += det.cantidad
                prod.save(update_fields=['stock'])
            return super().delete(*args, **kwargs)

    def __str__(self):
        return f"Pedido #{self.id} - {self.cliente}"


class DetallePedido(models.Model):
    pedido = models.ForeignKey('Pedido', related_name='detalles', on_delete=models.CASCADE)
    producto = models.ForeignKey('Producto', on_delete=models.PROTECT)
    cantidad = models.PositiveIntegerField(validators=[MinValueValidator(1)])
    precio_unitario = models.DecimalField(
        max_digits=10,
        decimal_places=2,
        blank=True,
        validators=[MinValueValidator(Decimal('0.00'))],
    )

    class Meta:
        verbose_name = 'Detalle de pedido'
        verbose_name_plural = 'Detalles de pedido'

    @property
    def subtotal(self):
        return ((self.precio_unitario or Decimal('0.00')) * self.cantidad).quantize(
            Decimal('0.01'), rounding=ROUND_HALF_UP
        )

    def clean(self):
        super().clean()
        if not self.producto_id or not self.cantidad:
            return
        anterior_cant = 0
        if self.pk:
            prev = DetallePedido.objects.filter(pk=self.pk).first()
            if prev and prev.producto_id == self.producto_id:
                anterior_cant = prev.cantidad
        disponible = self.producto.stock + anterior_cant
        if self.cantidad > disponible:
            raise ValidationError({
                'cantidad': f'Stock insuficiente para "{self.producto.nombre}". Disponible: {disponible} {self.producto.unidad_medida}.'
            })

    def save(self, *args, **kwargs):
        with transaction.atomic():
            prod_nuevo = Producto.objects.select_for_update().get(pk=self.producto_id)
            if self.precio_unitario is None:
                fecha_ped = self.pedido.fecha_pedido if self.pedido_id else timezone.localdate()
                self.precio_unitario = prod_nuevo.calcular_precio_unitario(
                    cantidad=self.cantidad,
                    fecha=fecha_ped,
                )

            if self.pk:
                prev = DetallePedido.objects.select_for_update().get(pk=self.pk)
                if prev.producto_id == self.producto_id:
                    disponible = prod_nuevo.stock + prev.cantidad
                    if self.cantidad > disponible:
                        raise ValidationError(f'Stock insuficiente ({disponible} disponible).')
                    prod_nuevo.stock = disponible - self.cantidad
                    prod_nuevo.save(update_fields=['stock'])
                else:
                    prod_prev = Producto.objects.select_for_update().get(pk=prev.producto_id)
                    prod_prev.stock += prev.cantidad
                    prod_prev.save(update_fields=['stock'])
                    if self.cantidad > prod_nuevo.stock:
                        raise ValidationError(f'Stock insuficiente ({prod_nuevo.stock} disponible).')
                    prod_nuevo.stock -= self.cantidad
                    prod_nuevo.save(update_fields=['stock'])
            else:
                if self.cantidad > prod_nuevo.stock:
                    raise ValidationError(f'Stock insuficiente ({prod_nuevo.stock} disponible).')
                prod_nuevo.stock -= self.cantidad
                prod_nuevo.save(update_fields=['stock'])

            super().save(*args, **kwargs)
            self.pedido.recalcular_total()

    def delete(self, *args, **kwargs):
        with transaction.atomic():
            pedido = self.pedido
            prod = Producto.objects.select_for_update().get(pk=self.producto_id)
            prod.stock += self.cantidad
            prod.save(update_fields=['stock'])
            res = super().delete(*args, **kwargs)
            pedido.recalcular_total()
            return res

    def __str__(self):
        return f"Pedido #{self.pedido_id} - {self.cantidad} x {self.producto.nombre}"


class Entrada(models.Model):
    proveedor = models.ForeignKey('Proveedor', on_delete=models.CASCADE)
    producto = models.ForeignKey('Producto', on_delete=models.CASCADE)
    cantidad = models.PositiveIntegerField(validators=[MinValueValidator(1)])
    costo_unitario = models.DecimalField(
        max_digits=10,
        decimal_places=2,
        default=Decimal('0.00'),
        validators=[MinValueValidator(Decimal('0.00'))],
    )
    fecha = models.DateTimeField(default=timezone.now, db_index=True)
    observaciones = models.TextField(null=True, blank=True)

    class Meta:
        verbose_name = 'Entrada de mercadería'
        verbose_name_plural = 'Entradas de mercadería'
        indexes = [
            models.Index(fields=['-fecha'], name='idx_entrada_fecha'),
        ]

    def save(self, *args, **kwargs):
        with transaction.atomic():
            prod_nuevo = Producto.objects.select_for_update().get(pk=self.producto_id)
            if self.pk:
                prev = Entrada.objects.select_for_update().get(pk=self.pk)
                if prev.producto_id == self.producto_id:
                    nuevo_stock = prod_nuevo.stock - prev.cantidad + self.cantidad
                    if nuevo_stock < 0:
                        raise ValidationError('No se puede reducir la entrada por debajo del stock ya vendido.')
                    prod_nuevo.stock = nuevo_stock
                    prod_nuevo.save(update_fields=['stock'])
                else:
                    prod_prev = Producto.objects.select_for_update().get(pk=prev.producto_id)
                    prod_prev.stock = max(0, prod_prev.stock - prev.cantidad)
                    prod_prev.save(update_fields=['stock'])
                    prod_nuevo.stock += self.cantidad
                    prod_nuevo.save(update_fields=['stock'])
            else:
                prod_nuevo.stock += self.cantidad
                prod_nuevo.save(update_fields=['stock'])

            super().save(*args, **kwargs)

    def delete(self, *args, **kwargs):
        with transaction.atomic():
            prod = Producto.objects.select_for_update().get(pk=self.producto_id)
            prod.stock = max(0, prod.stock - self.cantidad)
            prod.save(update_fields=['stock'])
            return super().delete(*args, **kwargs)

    def __str__(self):
        return f"Entrada +{self.cantidad} {self.producto.nombre} ({self.proveedor.nombre})"


class Salida(models.Model):
    fecha = models.DateTimeField(default=timezone.now)
    destino = models.CharField(max_length=100, null=True, blank=True)
    observaciones = models.TextField(null=True, blank=True)

    class Meta:
        verbose_name = 'Salida'
        verbose_name_plural = 'Salidas'

    def __str__(self):
        return f"Salida #{self.id} - {self.destino or 'General'}"


class Factura(models.Model):
    total = models.DecimalField(
        max_digits=10,
        decimal_places=2,
        null=True,
        blank=True,
        validators=[MinValueValidator(Decimal('0.00'))],
    )
    fecha = models.DateTimeField(default=timezone.now)
    salida = models.ForeignKey('Salida', on_delete=models.CASCADE)

    class Meta:
        verbose_name = 'Factura'
        verbose_name_plural = 'Facturas'

    def __str__(self):
        return f"Factura #{self.id} - S/ {self.total}"


class DescuentoPorVolumen(models.Model):
    cantidad_minima = models.PositiveIntegerField(validators=[MinValueValidator(1)], null=True, blank=True)
    descuento = models.DecimalField(
        max_digits=5,
        decimal_places=2,
        null=True,
        blank=True,
        validators=[MinValueValidator(Decimal('0.00')), MaxValueValidator(Decimal('100.00'))],
    )
    producto = models.ForeignKey('Producto', related_name='descuentos_volumen', on_delete=models.CASCADE)

    class Meta:
        verbose_name = 'Descuento por volumen'
        verbose_name_plural = 'Descuentos por volumen'

    def __str__(self):
        return f"{self.descuento}% desde {self.cantidad_minima} und ({self.producto.nombre})"


class DescuentoTemporal(models.Model):
    descuento = models.DecimalField(
        max_digits=5,
        decimal_places=2,
        validators=[MinValueValidator(Decimal('0.00')), MaxValueValidator(Decimal('100.00'))],
    )
    fecha_inicio = models.DateField(null=True, blank=True)
    fecha_fin = models.DateField(null=True, blank=True)

    class Meta:
        verbose_name = 'Descuento temporal'
        verbose_name_plural = 'Descuentos temporales'

    def __str__(self):
        return f"Descuento temporal de {self.descuento}%"


class Promocion(models.Model):
    descuento = models.DecimalField(
        max_digits=5,
        decimal_places=2,
        validators=[MinValueValidator(Decimal('0.00')), MaxValueValidator(Decimal('100.00'))],
    )
    fecha_inicio = models.DateField(null=True, blank=True)
    fecha_fin = models.DateField(null=True, blank=True)
    categoria = models.ForeignKey('Categoria', on_delete=models.CASCADE)

    class Meta:
        verbose_name = 'Promoción'
        verbose_name_plural = 'Promociones'

    def __str__(self):
        return f"Promoción {self.descuento}% en {self.categoria.nombre}"
