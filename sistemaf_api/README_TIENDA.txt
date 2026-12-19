# TECNOMARKET — Tienda de productos tecnológicos con API REST

Esta versión cambia la pantalla administrativa por una **tienda web para clientes**, basada en el proyecto que compartiste. Incluye catálogo, búsqueda, filtros, carrito y formulario de pedido. La API guarda los pedidos en las tablas CLIENTE, FACTURA y DETALLEV y descuenta el stock dentro de una transacción.

## Requisitos
- Windows 10/11
- Node.js LTS 18 o superior
- XAMPP con MySQL y phpMyAdmin
- Visual Studio Code y Live Server

## 1. Instalar la base de datos
1. Abre XAMPP y enciende MySQL.
2. Entra a http://localhost/phpmyadmin
3. Importa `database/sistemaf_setup.sql` desde la carpeta del proyecto.
4. El script crea la base SISTEMAF, tablas y datos de ejemplo.

**Aviso:** el SQL elimina y vuelve a crear las tablas. Úsalo para una instalación nueva/de prueba. Haz una copia de seguridad si tienes información que deseas conservar.

## 2. Configurar e iniciar la API
1. Abre la carpeta `backend` en VS Code.
2. En la terminal ejecuta `npm install`.
3. Copia `.env.example` y nombra la copia `.env`.
4. En `.env`, configura usuario/contraseña de MySQL. En XAMPP suele ser `DB_USER=root` y `DB_PASSWORD=` vacío, si no modificaste la contraseña.
5. Cambia `JWT_SECRET` por una cadena privada de al menos 32 caracteres.
6. Ejecuta `npm run dev`.

La API queda en http://localhost:8081.

## 3. Abrir la tienda
1. En VS Code abre la carpeta `frontend`.
2. Haz clic derecho en `tienda.html` y elige **Open with Live Server**.
3. La tienda carga el catálogo desde la API.

## 4. Probar la compra
1. Agrega uno o más productos al carrito.
2. Abre el carrito y pulsa “Continuar compra”.
3. Completa nombre, apellido, teléfono, distrito y dirección.
4. Pulsa “Confirmar pedido”.
5. La API registra al cliente, crea la factura y sus detalles, y descuenta las unidades del stock. El pedido se confirma solo si todas las operaciones se completan.

## 5. Comprobaciones
- http://localhost:8081/health — debe indicar `status: ok` y `database: connected`.
- http://localhost:8081/api-docs — documentación Swagger.
- http://localhost:8081/tienda/catalogo — catálogo público en JSON.
- http://localhost:8081/tienda/distritos — distritos disponibles para entrega.

## 6. Endpoints de tienda
- `GET /tienda/catalogo` — productos con stock disponible.
- `GET /tienda/distritos` — distritos para el formulario.
- `POST /tienda/pedidos` — crea cliente, factura y detalle; valida stock y descuenta inventario.

## 7. Problemas frecuentes
- **No se puede conectar:** comprueba que MySQL y la API estén encendidos.
- **ECONNREFUSED:** inicia `npm run dev` en backend.
- **Access denied:** revisa DB_USER y DB_PASSWORD en `.env`.
- **No hay distritos/productos:** importa el SQL y comprueba que SISTEMAF tenga los datos de ejemplo.
- **Puerto ocupado:** cambia PORT en `.env` y también API en `frontend/js/tienda.js`.
- **CORS:** abre la tienda con Live Server, no con doble clic en el HTML. Si tu `.env` limita CORS_ORIGIN, agrega el origen de Live Server y reinicia el backend.

## Importante
La interfaz usa imágenes ilustradas con iconos/emoji para evitar depender de enlaces de imágenes externos. Los productos y precios proceden de MySQL. El proyecto es una base académica: para vender en producción se requiere pasarela de pago, HTTPS, política de privacidad, validaciones adicionales y credenciales seguras.
