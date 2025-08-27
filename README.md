# Aplicación de Búsqueda de Libros con Flutter

Esta es una aplicación de Flutter que utiliza la API de Google Books para buscar libros y permite a los usuarios guardar sus libros favoritos localmente.

## Características

* **Búsqueda de Libros:** Busca libros utilizando la API de Google Books.
* **Visualización de Detalles del Libro:** Muestra información detallada de cada libro, incluyendo título, autor, descripción e imagen de portada.
* **Favoritos:** Guarda y gestiona una lista de libros favoritos localmente en el dispositivo.
* **Tema Claro/Oscuro:** Soporte para tema claro y oscuro.
* **Navegación:** Implementación de navegación entre pantallas utilizando go_router.
* **Gestión de Estado:** Uso de Riverpod para la gestión de estado.
* **Almacenamiento Local:** Persistencia de datos de favoritos utilizando Hive.

## Estructura del Proyecto

El proyecto sigue una arquitectura limpia y organizada en las siguientes capas:

* **Data:** Contiene los modelos de datos, fuentes de datos (remotas y locales) y repositorios.
* **Application:** Lógica de negocio de la aplicación, incluyendo providers y controladores.
* **Presentation:** UI de la aplicación, incluyendo widgets y pantallas.
* **Core:** Componentes principales y utilidades compartidas como el tema de la aplicación y el enrutador.


