@echo off
cls

:: obtener el nombre del archivo sin extensión
set "projectName=%~n0"

:: crear carpeta con el nombre del archivo
mkdir "%projectName%"
cd "%projectName%"

:: crear subcarpetas
mkdir notebooks src

:: crear entorno virtual
python -m venv .venv

:: crear estructura MVC dentro de src
cd src
mkdir model view controller

:: activar entorno virtual
cd..
cd .venv\scripts
call activate

:: actualizar Python
cd..
cd..
Python -m pip install --upgrade pip

:: entrar entorno de programación vsc
code .