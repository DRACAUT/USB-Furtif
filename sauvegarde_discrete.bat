@echo off
setlocal enabledelayedexpansion

:: --- 1. IDENTIFICATION DE LA CLE USB ---
:: %~d0 récupère juste la lettre de la clé (par exemple E: ou G:)
set "usb_drive=%~d0"

:: --- 2. RECHERCHE DE L'AUTRE FENETRE OUVERTE ---
:: On demande à PowerShell de chercher les fenêtres ouvertes
:: MAIS on exclut (-notlike) les fenêtres dont le chemin commence par la lettre de la clé USB
set "psCmd=$app = New-Object -ComObject Shell.Application; $windows = $app.Windows() | Where-Object { $_.Document.Folder.Self.Path -ne $null -and $_.Document.Folder.Self.Path -notlike '%usb_drive%*' }; if ($windows) { @($windows)[0].Document.Folder.Self.Path }"

for /f "usebackq delims=" %%I in (`powershell -command "%psCmd%"`) do set "source_active=%%I"

:: --- 3. VERIFICATIONS ---
:: Si aucune autre fenêtre n'est trouvée
if "%source_active%"=="" exit

:: --- 4. PREPARATION DU DOSSIER SUR LA CLE ---
set "d=%date:~-4%-%date:~3,2%-%date:~0,2%"
set "t=%time:~0,2%h%time:~3,2%"
set "t=%t: =0%"
set "dest=%~dp0Sauvegardes\%d%_%t%"

if not exist "%dest%" mkdir "%dest%"

:: --- 5. L'ASPIRATION (COPIE SILENCIEUSE) ---
robocopy "%source_active%" "%dest%" /E /Z /R:0 /W:0 /XD "Sauvegardes" /NFL /NDL /NJH /NJS