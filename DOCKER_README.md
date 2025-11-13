# Docker Compose Setup

Este archivo `docker-compose.yml` configura todo el entorno de la aplicación EcoVida en contenedores Docker.

## Servicios Incluidos

### Microservicios Backend
1. **usuarios** (puerto 3005) - Gestión de usuarios
   - Base de datos: `usuarios_db` (PostgreSQL en puerto 5435)
   
2. **prestamos** (puerto 3002) - Gestión de préstamos
   - Base de datos: `prestamos_db` (PostgreSQL en puerto 5434)
   
3. **pagos** (puerto 3003) - Gestión de pagos
   - Base de datos: `pagos_db` (PostgreSQL en puerto 5433)

### Frontend
- **frontend** (puerto 3000) - Next.js application

### Herramientas de Análisis
- **sonarqube** (puerto 9000) - Análisis de calidad de código

## Requisitos

- Docker >= 20.10
- Docker Compose >= 2.0
- Al menos 4GB de RAM disponibles

## Instrucciones de Uso

### 1. Iniciar los servicios

```bash
docker-compose up --build
```

Este comando:
- Construye las imágenes de los microservicios y frontend
- Crea e inicia todos los contenedores
- Inicializa las bases de datos PostgreSQL

### 2. Verificar que los servicios están corriendo

```bash
docker-compose ps
```

Deberías ver algo como:

```
NAME                COMMAND                  SERVICE             STATUS              PORTS
pagos               "docker-entrypoint.s…"   pagos               Up 2 minutes        0.0.0.0:3003->3003/tcp
pagos_db            "docker-entrypoint.s…"   pagos_db            Up 2 minutes        0.0.0.0:5433->5432/tcp
prestamos           "docker-entrypoint.s…"   prestamos           Up 2 minutes        0.0.0.0:3002->3002/tcp
prestamos_db        "docker-entrypoint.s…"   prestamos_db        Up 2 minutes        0.0.0.0:5434->5432/tcp
usuarios            "docker-entrypoint.s…"   usuarios            Up 2 minutes        0.0.0.0:3005->5005/tcp
usuarios_db         "docker-entrypoint.s…"   usuarios_db         Up 2 minutes        0.0.0.0:5435->5432/tcp
frontend            "npm start"              frontend            Up 2 minutes        0.0.0.0:3000->3000/tcp
sonarqube           "/opt/sonarqube/dock…"   sonarqube           Up 2 minutes        0.0.0.0:9000->9000/tcp
```

### 3. Acceder a la aplicación

- **Frontend:** http://localhost:3000
- **SonarQube:** http://localhost:9000

### 4. Credenciales de Base de Datos

Todas las bases de datos usan:
- Usuario: `postgres`
- Contraseña: `diego123`

### 5. Detener los servicios

```bash
docker-compose down
```

### 6. Eliminar volúmenes (borrar datos persistentes)

```bash
docker-compose down -v
```

## Solución de Problemas

### Los contenedores no inician

Verifica los logs:
```bash
docker-compose logs [servicio]
# Ejemplo:
docker-compose logs usuarios
docker-compose logs frontend
```

### Puerto ya en uso

Si algún puerto está en uso, puedes modificar el `docker-compose.yml` y cambiar los puertos mapeados.

### Limpiar todo y empezar de nuevo

```bash
docker-compose down -v
docker system prune -a
docker-compose up --build
```

## Estructura de Datos

Las bases de datos se inicializan automáticamente con los scripts SQL en la carpeta `db-init/`:
- `init-usuarios.sql` - Tablas para usuarios, roles, datos financieros e historial crediticio
- `init-prestamos.sql` - Tablas para préstamos y amortización
- `init-pagos.sql` - Tabla de pagos

## Variables de Entorno

El archivo `docker-compose.yml` define automáticamente:
- `NODE_ENV=production`
- `DATABASE_URL` para cada servicio
- URLs de conexión entre servicios

## Networking

Todos los servicios están conectados a través de redes Docker:
- **backend**: conecta los microservicios con sus bases de datos
- **frontend**: conecta el frontend con el frontend (aislado de BD)

Dentro de los contenedores, los servicios se comunican por sus nombres de servicio:
- `http://usuarios:3005`
- `http://prestamos:3002`
- `http://pagos:3003`

## Volúmenes Persistentes

Los datos de las bases de datos se almacenan en volúmenes de Docker:
- `pagos_data`
- `prestamos_data`
- `usuarios_data`
- `sonarqube_data`
- `sonarqube_extensions`

Estos volúmenes persisten incluso cuando se detienen los contenedores.
