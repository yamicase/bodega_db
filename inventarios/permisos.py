from functools import wraps
from django.contrib import messages
from django.contrib.auth.decorators import login_required
from django.shortcuts import redirect
from .models import Empleado

ETIQUETAS_ROL = {
    Empleado.ROL_ADMIN: 'Administrador',
    Empleado.ROL_CAJERO: 'Cajero',
    Empleado.ROL_ALMACEN: 'Almacén',
}


def obtener_rol_usuario(user):
    if not user or not user.is_authenticated:
        return None
    if user.is_superuser:
        return Empleado.ROL_ADMIN
    perfil = getattr(user, 'perfil_empleado', None)
    if perfil and perfil.rol in ETIQUETAS_ROL:
        return perfil.rol
    if perfil and perfil.rol:
        texto = perfil.rol.strip().lower()
        if 'admin' in texto:
            return Empleado.ROL_ADMIN
        if 'almac' in texto:
            return Empleado.ROL_ALMACEN
    return Empleado.ROL_CAJERO


def contexto_permisos_rol(request):
    rol = obtener_rol_usuario(getattr(request, 'user', None))
    return {
        'rol_actual': rol,
        'rol_etiqueta': ETIQUETAS_ROL.get(rol, ''),
        'es_admin': rol == Empleado.ROL_ADMIN,
        'puede_ventas': rol in (Empleado.ROL_ADMIN, Empleado.ROL_CAJERO),
        'puede_almacen': rol in (Empleado.ROL_ADMIN, Empleado.ROL_ALMACEN),
    }


def rol_requerido(*roles_permitidos):
    def decorador(vista_func):
        @login_required
        @wraps(vista_func)
        def _envoltura(request, *args, **kwargs):
            rol = obtener_rol_usuario(request.user)
            if rol not in roles_permitidos:
                messages.error(request, 'No tienes permisos con tu rol actual para acceder a esa sección.')
                return redirect('inicio')
            return vista_func(request, *args, **kwargs)
        return _envoltura
    return decorador
