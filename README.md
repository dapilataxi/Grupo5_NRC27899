# EcoVida — Plataforma de Préstamos con Microservicios

Aplicación web para la **gestión de préstamos personales**: los clientes solicitan préstamos, consultan su tabla de amortización y pagan sus cuotas, mientras los administradores evalúan solicitudes con base en datos financieros e historial crediticio.

Está construida con una arquitectura de **microservicios** (usuarios, préstamos y pagos), cada uno con su propia base de datos PostgreSQL, y un frontend en **Next.js + React + TypeScript**. Todo el sistema se levanta con **Docker Compose**.

> Proyecto académico — Universidad de las Fuerzas Armadas ESPE.

---

## Arquitectura

```
                 ┌──────────────────────────────┐
                 │  Frontend · Next.js / React  │  :3000
                 └──────────────┬───────────────┘
                                │ REST + JWT
       ┌────────────────────────┼────────────────────────┐
       ▼                        ▼                        ▼
┌──────────────┐        ┌──────────────┐        ┌──────────────┐
│   usuarios   │ :3005  │  préstamos   │ :3002  │    pagos     │ :3003
│ auth · roles │◄───────│ amortización │◄───────│    cuotas    │
└──────┬───────┘        └──────┬───────┘        └──────┬───────┘
       ▼                       ▼                       ▼
  PostgreSQL              PostgreSQL              PostgreSQL
  usuarios_db             prestamos_db            pagos_db
```

- Cada microservicio tiene **su propia base de datos** (*database per service*), por lo que se puede desplegar y escalar de forma independiente.
- Los servicios se comunican por **HTTP/REST** y comparten la validación de identidad mediante **JWT**.

## Stack tecnológico

| Capa | Tecnologías |
|---|---|
| Frontend | Next.js 15, React 19, TypeScript, Tailwind CSS, Bootstrap, Axios |
| Backend | Node.js, Express, JWT, bcrypt, Nodemailer |
| Base de datos | PostgreSQL 15 (una por microservicio) |
| Infraestructura | Docker, Docker Compose |
| Calidad de código | SonarQube, ESLint |

## Funcionalidades

**Cliente**
- Registro con verificación de cuenta por correo electrónico e inicio de sesión con JWT.
- Solicitud de préstamos y consulta de su detalle.
- Tabla de amortización y pago de cuotas.
- Consulta del estado de pagos, datos financieros e historial crediticio.

**Administrador**
- Aprobación o rechazo de solicitudes de préstamo.
- Registro de datos financieros e historial crediticio de los clientes.
- Gestión de amortizaciones e historial de pagos.
- Consulta del perfil de cada usuario.

## Principales endpoints

| Servicio | Método | Ruta | Descripción |
|---|---|---|---|
| usuarios | POST | `/register` | Registro de usuario |
| usuarios | POST | `/login` | Inicio de sesión (devuelve JWT) |
| usuarios | GET | `/verify` | Verificación de cuenta por correo |
| usuarios | GET | `/:usuarioId/historial-crediticio` | Historial crediticio |
| préstamos | POST | `/solicitar` | Solicitar un préstamo |
| préstamos | PUT | `/aprobar` · `/rechazar` | Evaluar una solicitud |
| préstamos | GET | `/amortizacion/:prestamoId` | Tabla de amortización |
| préstamos | PUT | `/amortizacion/:cuotaId/pagar` | Pagar una cuota |
| pagos | POST | `/realizar` | Registrar un pago |
| pagos | GET | `/historial` | Historial de pagos |

## Cómo ejecutarlo

### Requisitos
- Docker y Docker Compose
- (Sin Docker) Node.js 18+ y PostgreSQL 15

### Con Docker (recomendado)

```bash
git clone https://github.com/dapilataxi/Grupo5_NRC27899.git
cd Grupo5_NRC27899

cp .env.example .env                                   # contraseña de PostgreSQL
cp backend/usuarios/.env.example  backend/usuarios/.env
cp backend/prestamos/.env.example backend/prestamos/.env
cp backend/pagos/.env.example     backend/pagos/.env
# Edita los .env con tus propios valores

docker compose up -d --build
```

| Servicio | URL |
|---|---|
| Frontend | http://localhost:3000 |
| API usuarios | http://localhost:3005 |
| API préstamos | http://localhost:3002 |
| API pagos | http://localhost:3003 |
| SonarQube | http://localhost:9000 |

### Sin Docker

Después de crear los archivos `.env`, levanta cada servicio en una terminal distinta:

```bash
cd backend/usuarios    && npm install && npm start
cd backend/prestamos   && npm install && npm start
cd backend/pagos       && npm install && npm start
cd frontend-plataforma && npm install && npm run dev
```

### Crear un usuario administrador

1. Regístrate desde la aplicación web.
2. Conéctate a `usuarios_db` (puerto `5435`) y cambia el rol de tu usuario a `admin`.

## Estructura del proyecto

```
├── backend/
│   ├── usuarios/          # Autenticación, roles, datos financieros e historial crediticio
│   ├── prestamos/         # Solicitudes, aprobación y amortización
│   └── pagos/             # Registro e historial de pagos
├── frontend-plataforma/   # Next.js + React + TypeScript
├── db-init/               # Scripts SQL de inicialización de cada base
├── docs/                  # Requerimientos funcionales
└── docker-compose.yml
```

## Autor

**Diego Alejandro Pilataxi Miranda** — [GitHub](https://github.com/dapilataxi)
