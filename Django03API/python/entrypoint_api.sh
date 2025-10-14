#!/bin/bash
# pip list
# pwd
# echo '------------------'
# ls -la
# echo '------------------'
# ls / -l
# echo '------------------'
# cat /code/.env
# echo '------------------'
# python manage.py showmigrations
# echo '------------------'
# # python manage.py collectstatic
# echo '------------------'
gunicorn django_comment_api.wsgi:application --bind 0.0.0.0:8200
