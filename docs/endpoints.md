# Endpoints principales

Todos se consumen a través del BFF (`http://localhost:8080`).

| Método y ruta | Uso | Acceso |
|---|---|---|
| `GET /api/shipments/track/{codigo}` | Seguimiento de un envío | Público |
| `GET, POST /api/customer/shipments` | Ver y crear pedidos propios | Cliente |
| `GET /api/customer/services` | Servicios disponibles | Cliente |
| `GET /api/operator/shipments` | Solicitudes por revisar | Operador |
| `POST /api/operator/shipments/{id}/accept` | Aceptar una solicitud | Operador |
| `GET /api/operator/confirmations/{codigo}` | Comprobante de aceptación | Operador |
| `GET, POST /api/shipments` | Listar y crear envíos | Administrador |
| `PUT /api/shipments/{id}/status` | Cambiar el estado | Administrador |
| `GET, POST /api/catalog/services` | Listar y crear servicios | Administrador |
| `PUT, DELETE /api/catalog/services/{id}` | Editar y eliminar servicios | Administrador |
| `GET /api/messaging/receipts` | Comprobantes procesados | Administrador |
| `GET /api/messaging/summary` | Resumen de mensajería | Administrador |
| `GET /api/rabbitmq/topology` | Colas, exchanges y enlaces | Administrador |
| `GET /api/report/kpis?range=last24h` | KPI de envíos | Administrador |
| `GET /api/report/top-destinations?range=last7d&limit=5` | Destinos más usados | Administrador |
| `GET, POST /api/report/kafka/topics` | Listar y crear tópicos | Administrador |
