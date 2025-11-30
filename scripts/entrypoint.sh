#!/bin/sh

set -e 

python manage.py collectstatic --noinput

gunicorn --bind 0.0.0.0:8000 --workers 4 --threads 2 personalwebsite.wsgi:application