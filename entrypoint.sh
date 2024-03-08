#!/bin/bash
function db_ready () {
    pg_isready -h $POSTGRES_HOST -U $POSTGRES_USER
    return $?
}

until db_ready
do
    echo "Connecting to $POSTGRES_DB@$POSTGRES_HOST|$POSTGRES_USER"
    echo "Waiting db to be ready..."
    sleep 2
done

python manage.py migrate
python manage.py runserver 0.0.0.0:8000