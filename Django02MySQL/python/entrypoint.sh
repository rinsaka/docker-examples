#!/bin/bash
# pip list
gunicorn django_comment.wsgi:application --bind 0.0.0.0:8000
