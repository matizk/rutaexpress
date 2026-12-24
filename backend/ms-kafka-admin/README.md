# Kafka Admin

Consulta, crea, modifica y elimina tópicos de Kafka. Solo permite escribir en tópicos con el prefijo `rutaexpress.demo.`.

- Puerto local: `8085`
- Salud: `GET /actuator/health`

## Pruebas

```powershell
.\mvnw.cmd verify
```

Para levantarlo con el resto del proyecto, revisa el [README principal](../../README.md).
