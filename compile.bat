
@echo off
setlocal

:: Configuration
set "MAIN_FILE=main"
set "OUT_DIR=output"

:: Création du dossier de sortie
if not exist "%OUT_DIR%" mkdir "%OUT_DIR%"

echo.
echo Compilation de %MAIN_FILE%.tex avec XeLaTeX...
echo.

:: Première compilation
xelatex -interaction=nonstopmode -halt-on-error -output-directory="%OUT_DIR%" "%MAIN_FILE%.tex"
if errorlevel 1 goto error

:: Compilation de la bibliographie avec Biber
echo.
echo Compilation de la bibliographie avec Biber...
biber --input-directory="%OUT_DIR%" --output-directory="%OUT_DIR%" "%MAIN_FILE%"
if errorlevel 1 goto error

:: Deuxième compilation : références et bibliographie
xelatex -interaction=nonstopmode -halt-on-error -output-directory="%OUT_DIR%" "%MAIN_FILE%.tex"
if errorlevel 1 goto error

:: Troisième compilation : stabilisation des références
xelatex -interaction=nonstopmode -halt-on-error -output-directory="%OUT_DIR%" "%MAIN_FILE%.tex"
if errorlevel 1 goto error

:: Copie du PDF à la racine
if exist "%OUT_DIR%\%MAIN_FILE%.pdf" (
    copy /Y "%OUT_DIR%\%MAIN_FILE%.pdf" ".\%MAIN_FILE%.pdf" >nul
    echo.
    echo [SUCCES] Compilation terminee.
    echo PDF copie a la racine du projet.
    exit /b 0
)

:error
echo.
echo [ERREUR] La compilation a echoue.
echo Consultez "%OUT_DIR%\%MAIN_FILE%.log"
exit /b 1
