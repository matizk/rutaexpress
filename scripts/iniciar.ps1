# Genera .env con claves locales aleatorias (solo la primera vez) y levanta el proyecto.
param([switch]$SoloConfigurar)
$ErrorActionPreference = 'Stop'
$raiz = Split-Path -Parent $PSScriptRoot
$envFile = Join-Path $raiz '.env'

if (-not (Test-Path -LiteralPath $envFile)) {
    $rng = [Security.Cryptography.RandomNumberGenerator]::Create()
    try {
        $lineas = Get-Content -LiteralPath (Join-Path $raiz '.env.example') | ForEach-Object {
            if ($_ -match '^([A-Z_]+)=GENERAR$') {
                $bytes = New-Object byte[] 24
                $rng.GetBytes($bytes)
                $matches[1] + '=' + [BitConverter]::ToString($bytes).Replace('-', '').ToLowerInvariant()
            } else { $_ }
        }
        [IO.File]::WriteAllLines($envFile, [string[]]$lineas, (New-Object Text.UTF8Encoding $false))
    } finally { $rng.Dispose() }
    Write-Output 'Se genero .env con claves locales. Git lo ignora.'
}
if ($SoloConfigurar) { return }

docker compose --project-directory $raiz up -d --build
if ($LASTEXITCODE -ne 0) { throw 'Docker Compose fallo. Revisa que Docker Desktop este abierto y los puertos libres.' }

Write-Output 'Aplicacion   http://localhost:4200'
Write-Output 'RabbitMQ     http://localhost:15672'
Write-Output 'Kafka UI     http://localhost:18089'
Write-Output 'Grafana      http://localhost:3000'
