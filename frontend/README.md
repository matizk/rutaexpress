# Frontend

Aplicación Angular de RutaExpress: seguimiento público y paneles de cliente, operador y administrador.

## Desarrollo

Requiere Node.js 24 y el BFF en `http://localhost:8080`.

```powershell
npm ci
npm start
```

## Pruebas

```powershell
npm test -- --watch=false
npm run build
```

La identidad se configura en `src/app/core/auth/cognito-settings.json` y `public/azure-config.json`. Solo llevan identificadores públicos, nunca un client secret.
