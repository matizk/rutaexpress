# BFF

Entrada única de la aplicación. Valida los JWT de Cognito y Entra ID, aplica los roles y reenvía cada ruta al microservicio correspondiente. Usa Spring Cloud Gateway.

- Puerto local: `8080`
- Salud: `GET /actuator/health`

## Pruebas

```powershell
.\mvnw.cmd verify
```

Para levantarlo con el resto del proyecto, revisa el [README principal](../../README.md).
