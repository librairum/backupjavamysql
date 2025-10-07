@echo off
set APPDIR=%~dp0

REM Instala el servicio correctamente
"%APPDIR%nssm.exe" install AppBackupService "%APPDIR%jre\bin\java.exe" -jar "%APPDIR%Backup_gm.jar"

REM Define el directorio de inicio
"%APPDIR%nssm.exe" set AppBackupService AppDirectory "%APPDIR%"

REM Inicia el servicio
"%APPDIR%nssm.exe" start AppBackupService

echo Servicio AppBackup instalado e iniciado.
pause
