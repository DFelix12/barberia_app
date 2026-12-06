# Barbería Pro

> **Prototipo interactivo en Flutter** para la gestión básica de una barbería (citas, clientes, servicios y productos) con datos de ejemplo en memoria y enfoque en flujo de interfaz y experiencia de usuario.

---

## Resumen del proyecto

**Barbería Pro** es una aplicación móvil construida con **Flutter** que presenta el flujo visual y la estructura de módulos de una barbería. Actualmente opera como **demostración frontend** con información simulada en memoria y formularios orientados a validar interfaz y flujo, sin conexión a un servidor remoto ni persistencia en base de datos.

---

## Módulos y funcionalidades

* **Inicio de sesión y registro:** Pantalla inicial de acceso con cuentas de demostración y formulario de registro que crea un perfil con rol de barbero e ingresa directamente al panel (`login_page.dart`, `auth_provider.dart`).
* **Panel principal (Dashboard):** Resumen visual con estadísticas ilustrativas, próximas citas y accesos rápidos a **Citas**, **Clientes**, **Servicios** y **Productos** (`dashboard_page.dart`).
* **Gestión de Citas:** Listado con cliente, servicio, fecha, precio y estado, junto con formulario para seleccionar cliente, servicio, fecha, hora y estado (`cita_provider.dart`).
* **Gestión de Clientes:** Directorio de contacto con vistas y formularios para alta y edición (`cliente_prodiver.dart`).
* **Gestión de Servicios:** Catálogo de servicios, precios y métricas ilustrativas como el precio promedio (`servicio_provider.dart`).
* **Gestión de Productos:** Inventario visual con precios, cantidades y alertas de stock bajo o agotado (`producto_provider.dart`).
* **Notificaciones y perfil:** Bandeja de avisos de ejemplo y pantalla de perfil con opciones de cuenta y cierre de sesión (`notificaciones_page.dart`, `perfil_page.dart`).

---

## Demostración visual

### Acceso y panel principal

| Inicio de sesión y registro | Panel principal |
| :---: | :---: |
| ![Inicio de sesión y registro](assets/gifs/login_registro.gif) | ![Panel principal](assets/gifs/panel_principal.gif) |

### Módulos de gestión

#### Citas
| Listado y flujo general | Crear cita | Editar cita |
| :---: | :---: | :---: |
| ![Citas listado](assets/gifs/citas_lista.gif) | ![Crear cita](assets/gifs/citas_crear.gif) | ![Editar cita](assets/gifs/citas_editar.gif) |

#### Clientes
| Listado y flujo general | Crear cliente | Editar cliente |
| :---: | :---: | :---: |
| ![Clientes listado](assets/gifs/clientes_lista.gif) | ![Crear cliente](assets/gifs/clientes_crear.gif) | ![Editar cliente](assets/gifs/clientes_editar.gif) |

#### Servicios
| Listado y flujo general | Crear servicio | Editar servicio |
| :---: | :---: | :---: |
| ![Servicios listado](assets/gifs/servicios_lista.gif) | ![Crear servicio](assets/gifs/servicios_crear.gif) | ![Editar servicio](assets/gifs/servicios_editar.gif) |

#### Productos
| Listado y flujo general | Crear producto | Editar producto |
| :---: | :---: | :---: |
| ![Productos listado](assets/gifs/productos_lista.gif) | ![Crear producto](assets/gifs/productos_crear.gif) | ![Editar producto](assets/gifs/productos_editar.gif) |

---

## Alcance actual y notas técnicas

Para mantener claridad sobre el estado real del código en su etapa actual:

* **Autenticación en memoria:** Las cuentas de prueba y el registro funcionan localmente sin validación contra un backend.
* **Datos mock / precargados:** Las métricas del panel y las listas iniciales de cada módulo usan datos de ejemplo.
* **Estado de formularios y acciones:** Las vistas de crear, editar y eliminar están construidas en gran medida a nivel de interfaz:
  * Los formularios de **Clientes**, **Servicios** y **Productos** validan entradas y muestran retroalimentación visual sin mutar aún las listas principales.
  * El formulario de **Citas** prepara los datos de la cita, pero la pantalla de listado aún no integra ese resultado.
  * Acciones como editar perfil o marcar notificaciones como leídas muestran avisos sin persistir cambios.
* **Próximos pasos naturales:** Conectar los *providers* a una API REST o base de datos persistente, completar la sincronización de altas/ediciones/bajas en las listas y calcular las métricas del panel de forma dinámica.

---

## Estructura del proyecto

```text
lib/
├── main.dart
├── providers/
│   ├── auth_provider.dart
│   ├── cita_provider.dart
│   ├── cliente_prodiver.dart
│   ├── servicio_provider.dart
│   └── producto_provider.dart
└── pages/
    ├── login_page.dart
    ├── dashboard_page.dart
    ├── notificaciones_page.dart
    └── perfil_page.dart
