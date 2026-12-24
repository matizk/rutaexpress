# RutaExpress

[![CI](https://github.com/matizk/rutaexpress/actions/workflows/ci.yml/badge.svg)](https://github.com/matizk/rutaexpress/actions/workflows/ci.yml)

Plataforma de logística para crear, aceptar y seguir envíos. Integra un frontend Angular, un BFF y cinco microservicios Spring Boot que se comunican con RabbitMQ y Kafka, con acceso mediante Amazon Cognito y Microsoft Entra ID.

![Inicio de RutaExpress](docs/img/inicio.png)

## Funcionalidades

- Seguimiento público de envíos por código, sin mostrar datos personales.
- Acceso separado para cliente, operador y administrador.
- Creación de pedidos por el cliente y aceptación por el operador, con comprobante.
- Administración de servicios, tarifas y cupos.
- Notificaciones, comprobantes y auditoría generados por eventos.
- Reportes de KPI y destinos más usados, actualizados desde Kafka.
- Administración de tópicos de Kafka y de colas de RabbitMQ.

## Arquitectura

```mermaid
flowchart LR
    W[Angular] --> B[BFF]
    B --> C[Catálogo]
    B --> S[Envíos]
    B --> M[Mensajería]
    B --> R[Reportes]
    B --> K[Kafka Admin]
    S -->|cupos| C
    S -->|outbox| Q[(RabbitMQ)]
    Q --> M
    S -->|eventos| T[(Kafka)]
    T --> R
    K --> T
    P[Prometheus] --> R
    G[Grafana] --> P
```

Cada servicio con datos propios usa su base PostgreSQL. Más detalle en [docs/arquitectura.md](docs/arquitectura.md) y [docs/endpoints.md](docs/endpoints.md).

## Tecnologías

| Área | Herramientas |
|---|---|
| Frontend | Angular 22, TypeScript, RxJS, AWS Amplify, MSAL, Vitest |
| Backend | Java 21, Spring Boot, Spring Cloud Gateway, Spring Security, Spring Data JPA, Maven |
| Datos y eventos | PostgreSQL 16, RabbitMQ, Apache Kafka |
| Identidad | Amazon Cognito, Microsoft Entra ID, JWT |
| Infraestructura | Docker Compose, Prometheus, Grafana, GitHub Actions |

## Estructura

```text
rutaexpress/
  frontend/            Aplicación Angular
  backend/
    bff/               Entrada única, JWT y roles
    ms-catalogo/       Servicios, tarifas y cupos
    ms-envios/         Envíos, estados y outbox
    ms-mensajeria/     Notificaciones, comprobantes y auditoría
    ms-reportes/       KPI desde eventos de Kafka
    ms-kafka-admin/    Administración de tópicos
  infra/               PostgreSQL, RabbitMQ, Prometheus y Grafana
  docs/                Arquitectura y endpoints
  scripts/             Arranque local
  docker-compose.yml
```

## Ejecución

Requisitos: Docker Desktop y PowerShell.

```powershell
git clone https://github.com/matizk/rutaexpress.git
cd rutaexpress
.\scripts\iniciar.ps1
```

El script genera un `.env` con claves locales aleatorias y levanta los contenedores. La aplicación queda en http://localhost:4200.

El inicio y el seguimiento público no requieren cuenta. Para usar los paneles hay que configurar un proveedor de identidad propio:

- **Cognito:** `COGNITO_*` en `.env` y `frontend/src/app/core/auth/cognito-settings.json`.
- **Entra ID (opcional):** `AZURE_*` en `.env` y `frontend/public/azure-config.json`.

Para detenerlo: `docker compose down`.

## Pruebas

```powershell
cd backend/ms-envios
.\mvnw.cmd verify
```

```powershell
cd frontend
npm ci
npm test -- --watch=false
```

GitHub Actions compila los seis componentes del backend y el frontend, y ejecuta sus pruebas, en cada cambio.

## Origen

Proyecto académico para Desarrollo Cloud Native (DSY1107), Duoc UC.

Este repositorio reúne en una sola estructura el código de los repositorios originales, que conservan el historial completo: [frontend](https://github.com/matizk/frontend-rutaexpress), [BFF](https://github.com/matizk/ms-rutaexpress-bff), [Catálogo](https://github.com/matizk/ms-rutaexpress-catalogo), [Envíos](https://github.com/matizk/ms-rutaexpress-envios), [Mensajería](https://github.com/matizk/ms-rutaexpress-mensajeria), [Reportes](https://github.com/matizk/ms-rutaexpress-reportes) y [Kafka Admin](https://github.com/matizk/ms-rutaexpress-kafka-admin). La configuración del despliegue en AWS está en [Envíos](https://github.com/matizk/ms-rutaexpress-envios/tree/main/deploy/aws).
