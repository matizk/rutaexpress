# Reportes

Calcula los KPI y los destinos más usados. Con el perfil `kafka` lee su propia tabla, actualizada por eventos; sin él consulta a Envíos por HTTP.

- Puerto local: `8082`
- Salud: `GET /actuator/health`

## Pruebas

```powershell
.\mvnw.cmd verify
```

Para levantarlo con el resto del proyecto, revisa el [README principal](../../README.md).
