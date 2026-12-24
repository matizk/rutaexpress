# Mensajería

Consume los eventos de RabbitMQ y guarda notificaciones, comprobantes y auditoría sin repetir resultados. También expone la administración de colas.

- Puerto local: `8084`
- Salud: `GET /actuator/health`

## Pruebas

```powershell
.\mvnw.cmd verify
```

Para levantarlo con el resto del proyecto, revisa el [README principal](../../README.md).
