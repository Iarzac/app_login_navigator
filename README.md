# Login Navigator (Flutter)

Práctica de **Programación para Dispositivos Móviles** — Universidad de Colima, FIME, 7°B.
Alumno: Isaac Arzac Ramírez.

App de dos pantallas (actividades) que se comunican con `Navigator`:

1. **Login:** captura usuario y clave y los envía a la segunda pantalla con `Navigator.push`.
2. **Resultado:** recibe los datos y, en un cuadro de diálogo, indica si el usuario es válido
   (ícono `verified_user` en verde) o no válido (ícono `gpp_bad` en rojo).

Además tiene colores de fondo personalizados y un ícono propio, generado con `flutter_launcher_icons`.

**Usuario de prueba:** `verduzco` / clave `verduzco`

## Capturas en el celular

| Login | Usuario válido | Acceso concedido |
|:---:|:---:|:---:|
| <img src="screenshots/1_login.jpg" width="200"> | <img src="screenshots/2_login_valido.jpg" width="200"> | <img src="screenshots/3_acceso_concedido.jpg" width="200"> |

| Usuario inválido | Diálogo de usuario no válido |
|:---:|:---:|
| <img src="screenshots/4_login_invalido.jpg" width="200"> | <img src="screenshots/5_dialogo_invalido.jpg" width="200"> |

## Ejecutar

```bash
flutter pub get
flutter run
```
