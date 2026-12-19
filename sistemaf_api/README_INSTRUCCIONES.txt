# SISTEMAF — Sistema de facturación con API REST

Proyecto basado en tu interfaz original, con un backend API en Node.js + Express, MySQL, autenticación JWT y documentación Swagger.

## Requisitos
- Windows 10/11
- Node.js LTS (18 o superior)
- XAMPP (MySQL y phpMyAdmin) o MySQL Server
- Visual Studio Code (recomendado) y extensión Live Server

## 1. Preparar la base de datos
1. Abre XAMPP y enciende **MySQL**.
2. Entra a `http://localhost/phpmyadmin`.
3. Importa `database/sistemaf_setup.sql`.
4. El script crea la base `SISTEMAF`, sus tablas y datos de ejemplo.

**Atención:** este SQL elimina y vuelve a crear las tablas. Úsalo en una base de pruebas o respalda tus datos antes de importarlo.

## 2. Configurar la API
1. Abre la carpeta `backend` en una terminal.
2. Ejecuta `npm install`.
3. Copia `.env.example` y crea un archivo llamado `.env` en esa misma carpeta.
4. Abre `.env` y configura `DB_USER` y `DB_PASSWORD` según tu MySQL. En XAMPP suele ser `root` y contraseña vacía, si no la cambiaste.
5. Cambia `JWT_SECRET` por una cadena privada de al menos 32 caracteres. No compartas ese valor.
6. Inicia el servidor con `npm run dev` (o `npm start`).

La API debe quedar en `http://localhost:8081`.

## 3. Comprobar que la API funciona
Abre estas direcciones:
- `http://localhost:8081/health` — debe responder `status: ok` y `database: connected`.
- `http://localhost:8081/api-docs` — documentación Swagger.

Si `/health` no conecta, revisa que MySQL esté encendido y que los datos de `.env` sean correctos.

## 4. Abrir la página web
1. En VS Code abre la carpeta `frontend`.
2. Abre `login.html` con Live Server.
3. Usa los datos de prueba:
   - Usuario: `admin`
   - Contraseña: `admin123`

La página usa la API en `http://localhost:8081`. No abras los HTML con doble clic (`file://`); utiliza Live Server para evitar problemas de origen/CORS.

## 5. Usuarios y permisos
- `ADMIN`: administra productos, distritos, empleados y usuarios; puede gestionar clientes y facturas.
- `VENDEDOR`: puede trabajar con clientes y facturas.
- `SOPORTE`: acceso de lectura según los controles de la interfaz.

El usuario administrador inicial del SQL usa contraseña de ejemplo en texto plano para facilitar la primera prueba. Cuando crees usuarios desde el endpoint `/usuarios`, la API guarda contraseñas con bcrypt. Para un proyecto real, cambia las credenciales de ejemplo y no uses contraseñas de prueba.

## 6. Orden correcto para iniciar cada vez
1. Iniciar MySQL en XAMPP.
2. Iniciar la API desde `backend` con `npm run dev`.
3. Abrir `frontend/login.html` con Live Server.
4. Iniciar sesión.

## Problemas comunes
- **ECONNREFUSED / No se pudo conectar:** la API no está ejecutándose o el puerto 8081 está ocupado.
- **Access denied for user:** revisa `DB_USER` y `DB_PASSWORD` del `.env`.
- **Unknown database SISTEMAF:** importa primero el SQL.
- **CORS:** usa Live Server en el puerto 5500. Si usa otro puerto, agrega ese origen a `CORS_ORIGIN` en `.env` y reinicia la API.
- **Usuario o contraseña incorrectos:** vuelve a importar el SQL de ejemplo o revisa la tabla `USUARIO`.
- **Error de clave duplicada:** el SQL de instalación está diseñado para una instalación limpia; no vuelvas a importarlo encima de datos que quieras conservar.

## Endpoints principales
- `POST /auth/login`
- `GET /health`
- `GET, POST /productos`; `PUT, DELETE /productos/:id`
- `GET, POST /clientes`; `PUT, DELETE /clientes/:id`
- `GET, POST /empleados`; `PUT, DELETE /empleados/:id`
- `GET, POST /distritos`; `PUT, DELETE /distritos/:id`
- `GET, POST /usuarios`; `PUT, DELETE /usuarios/:id` (ADMIN)
- `GET, POST /facturas`; `PUT, DELETE /facturas/:id`
- `GET /api-docs` (Swagger)

## Nota sobre fiabilidad
El proyecto incluye validaciones, control de roles, transacciones para registrar facturas, actualización de stock y mensajes de error de API. Aun así, no es posible prometer “cero errores” sin ejecutarlo en tu computadora y conocer tu versión/configuración de MySQL. Sigue el orden de instalación y, si aparece un error, envía una captura del mensaje completo para corregirlo.
