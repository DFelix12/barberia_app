![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)

# Barbería Pro

> Prototipo en **Flutter** para explorar la interfaz y los flujos básicos de una barbería (**citas, clientes, servicios y productos**). Funciona como demostración visual con datos de ejemplo en memoria, sin servidor ni base de datos conectada.

---

## Qué incluye

- **Login y registro:** Acceso con cuentas de prueba y registro con rol de barbero hacia el panel (`login_page.dart`, `auth_provider.dart`).
- **Panel principal:** Resumen visual, próximas citas y accesos a los módulos (`dashboard_page.dart`).
- **Citas:** Listado con cliente, servicio, fecha, precio y estado, más formulario de cita (`cita_provider.dart`).
- **Clientes:** Directorio de contacto y formularios para crear o editar (`cliente_prodiver.dart`).
- **Servicios:** Catálogo con precios y métricas como el promedio (`servicio_provider.dart`).
- **Productos:** Inventario con precios, cantidades y alertas de stock bajo o agotado (`producto_provider.dart`).
- **Notificaciones y perfil:** Avisos, datos de cuenta y cierre de sesión (`notificaciones_page.dart`, `perfil_page.dart`).

---

## Vista previa (GIFs)

### Acceso y panel principal

| Login y registro | Panel principal |
| :---: | :---: |
| <img width="344" height="782" alt="login_registro" src="https://github.com/user-attachments/assets/e5cb0364-c931-434b-b5cc-cf9ac7e5ccfa" /> | <img width="344" height="782" alt="panel_principal" src="https://github.com/user-attachments/assets/7e7f9607-71b5-456c-be79-f44bbdd2890a" /> |

### Módulos (listado, crear y editar)

| Citas | Clientes |
| :---: | :---: |
| <img width="344" height="782" alt="citas_lista_crear_editar" src="https://github.com/user-attachments/assets/393534a6-736d-445f-8d53-29c60f0bd6a0" /> | <img width="344" height="782" alt="clientes_lista_crear_editar" src="https://github.com/user-attachments/assets/e8f4a818-5a7d-4229-83c5-e93688cd5d60" /> |

| Servicios | Productos |
| :---: | :---: |
| <img width="344" height="782" alt="servicios_lista_crear_editar" src="https://github.com/user-attachments/assets/6ed9ee60-afec-4f19-a335-94dc6f7d8cd3" /> | <img width="344" height="782" alt="productos_lista_crear_editar" src="https://github.com/user-attachments/assets/cd4fcdb5-8edf-44ca-ad51-ffb24cdb1e2f" /> |

---

## Alcance actual

- **Datos en memoria:** El inicio de sesión, el panel y las listas iniciales usan información de ejemplo.
- **Formularios en etapa visual:** Las vistas de crear, editar y eliminar están mayormente armadas; los formularios de **Clientes**, **Servicios** y **Productos** validan y muestran aviso sin modificar aún las listas, y el de **Citas** prepara la cita sin integrarla todavía al listado. Opciones como editar perfil o marcar notificaciones como leídas solo muestran mensaje.

---

## Cómo correrlo en local

Solo necesitas tener **Flutter** instalado y un emulador o teléfono Android conectado (con **Depuración USB** activada si usas teléfono físico).

1. Clona el repositorio y entra a la carpeta:
   ```bash
   git clone <URL_DEL_REPOSITORIO>
   cd barberia_app

2. Descarga dependencias, verifica tu dispositivo y corre la app:
   ```bash
   flutter pub get
   flutter devices
   flutter run
