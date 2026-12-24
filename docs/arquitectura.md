# Arquitectura

El navegador solo habla con el BFF. El BFF valida el JWT, aplica los roles y reenvía cada ruta al microservicio correspondiente.

| Servicio | Puerto local | Datos |
|---|---|---|
| Frontend | 4200 | - |
| BFF | 8080 | - |
| Catálogo | 8081 | `catalog_db` |
| Envíos | 5000 | `shipments_db` |
| Mensajería | 8084 | `messaging_db` |
| Reportes | 8082 | `report_db` |
| Kafka Admin | 8085 | - |

## Flujo de un envío

`CREADO → ACEPTADO → EN_BODEGA → EN_RUTA → ENTREGADO`

Un envío puede cancelarse antes de terminar y no puede saltarse estados. Al aceptarlo, Envíos descuenta un cupo en Catálogo.

## Eventos

- **RabbitMQ:** Envíos guarda el cambio y el evento en la misma transacción (outbox). Después lo publica y lo marca como enviado al recibir la confirmación. Mensajería crea la notificación, el comprobante y la auditoría.
- **Kafka:** Envíos publica el estado de cada envío y Reportes mantiene su propia tabla para calcular los KPI.

La entrega es al menos una vez. Mensajería guarda una clave única por evento para no repetir resultados y Reportes conserva el último estado de cada envío.

## Acceso

| Perfil | Proveedor | Alcance |
|---|---|---|
| Público | - | Seguimiento por código |
| Cliente | Cognito | Sus pedidos y servicios disponibles |
| Operador | Microsoft Entra ID | Revisar y aceptar solicitudes, ver comprobantes |
| Administrador | Cognito | Catálogo, envíos, reportes y mensajería |
