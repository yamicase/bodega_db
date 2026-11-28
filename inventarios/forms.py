from django import forms
from django.contrib.auth import get_user_model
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


class CategoriaForm(forms.ModelForm):
    class Meta:
        model = Categoria
        fields = ['nombre', 'descripcion']


class ProveedorForm(forms.ModelForm):
    class Meta:
        model = Proveedor
        fields = ['nombre', 'direccion', 'telefono', 'email']


class ProductoForm(forms.ModelForm):
    class Meta:
        model = Producto
        fields = [
            'codigo',
            'nombre',
            'descripcion',
            'precio_compra',
            'precio_venta',
            'stock',
            'unidad_medida',
            'descuento',
            'categoria',
            'proveedor',
        ]


class EntradaForm(forms.ModelForm):
    class Meta:
        model = Entrada
        fields = ['proveedor', 'producto', 'cantidad', 'costo_unitario', 'observaciones']


class ClienteForm(forms.ModelForm):
    class Meta:
        model = Cliente
        fields = ['nombre', 'apellido', 'telefono', 'email', 'direccion']


class PedidoForm(forms.ModelForm):
    class Meta:
        model = Pedido
        fields = ['cliente', 'empleado', 'fecha_pedido', 'hora_pedido']
        widgets = {
            'fecha_pedido': forms.DateInput(attrs={'type': 'date'}),
            'hora_pedido': forms.TimeInput(attrs={'type': 'time'}),
        }


class DetallePedidoForm(forms.ModelForm):
    class Meta:
        model = DetallePedido
        fields = ['producto', 'cantidad', 'precio_unitario']


class EmpleadoForm(forms.ModelForm):
    username = forms.CharField(
        max_length=50,
        required=False,
        label='Usuario',
    )
    password = forms.CharField(
        required=False,
        widget=forms.PasswordInput(render_value=False),
        label='Contraseña',
    )

    class Meta:
        model = Empleado
        fields = ['nombre', 'apellido', 'rol', 'telefono', 'email', 'salario', 'fecha_contratacion']
        widgets = {
            'fecha_contratacion': forms.DateInput(attrs={'type': 'date'}),
        }

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        if self.instance and self.instance.pk and self.instance.usuario:
            self.fields['username'].initial = self.instance.usuario.username

    def clean_username(self):
        uname = self.cleaned_data.get('username', '').strip()
        if not uname:
            return ''
        User = get_user_model()
        qs = User.objects.filter(username=uname)
        if self.instance and self.instance.pk and self.instance.usuario_id:
            qs = qs.exclude(pk=self.instance.usuario_id)
        if qs.exists():
            raise forms.ValidationError('Ese nombre de usuario ya está en uso.')
        return uname

    def save(self, commit=True):
        empleado = super().save(commit=False)
        uname = self.cleaned_data.get('username', '').strip()
        pwd = self.cleaned_data.get('password', '').strip()
        User = get_user_model()

        if uname:
            if empleado.usuario:
                user = empleado.usuario
                user.username = uname
            else:
                user = User(username=uname)
            user.email = empleado.email or ''
            user.first_name = empleado.nombre
            user.last_name = empleado.apellido
            user.is_staff = empleado.rol == Empleado.ROL_ADMIN
            if pwd:
                user.set_password(pwd)
            elif not user.pk:
                user.set_password('12345678')
            user.save()
            empleado.usuario = user

        if commit:
            empleado.save()
        return empleado
