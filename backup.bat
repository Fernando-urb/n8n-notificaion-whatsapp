@echo off
REM Script de Backup Automático para n8n
REM Ejecuta este script para crear un backup de tus workflows y configuraciones

SET BACKUP_DIR=backups
SET DATE_TIME=%date:~-4%%date:~3,2%%date:~0,2%-%time:~0,2%%time:~3,2%%time:~6,2%
SET DATE_TIME=%DATE_TIME: =0%

REM Crear carpeta de backups si no existe
if not exist "%BACKUP_DIR%" mkdir "%BACKUP_DIR%"

REM Crear backup
echo 📦 Creando backup de n8n...
tar -czf "%BACKUP_DIR%\n8n-backup-%DATE_TIME%.tar.gz" n8n_data
echo ✅ Backup creado: %BACKUP_DIR%\n8n-backup-%DATE_TIME%.tar.gz

REM Mantener solo los últimos 7 backups
echo 🧹 Limpiando backups antiguos...
for /f "skip=7 delims=" %%F in ('dir /b /o-d "%BACKUP_DIR%\*.tar.gz" 2^>nul') do (
    echo Eliminando backup antiguo: %%F
    del "%BACKUP_DIR%\%%F"
)

echo.
echo ✅ ¡Backup completado!
echo.
pause
