# Envíos

Crea envíos y controla sus estados. Publica los eventos hacia RabbitMQ mediante un outbox transaccional y hacia Kafka para los reportes.

- Puerto local: `5000`
- Salud: `GET /actuator/health`

## Pruebas

```powershell
.\mvnw.cmd verify
```

Para levantarlo con el resto del proyecto, revisa el [README principal](../../README.md).
