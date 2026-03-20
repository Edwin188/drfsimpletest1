#!/usr/bin/env bash
# exit on error
set -o errexit

# Instalar dependencias
pip install -r requirements.txt

# Recolectar archivos estáticos (Para que se vea bonito el CSS)
python manage.py collectstatic --no-input

# Ejecutar las migraciones (Para solucionar el Error 500)
python manage.py migrate