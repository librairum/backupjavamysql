@echo off
set APPDIR=%~dp0

REM Detiene el servicio
"%APPDIR%nssm.exe" stop AppBackupService

REM Elimina el servicio
"%APPDIR%nssm.exe" remove AppBackupService confirm

echo Servicio AppBackup detenido y eliminado.
pause
