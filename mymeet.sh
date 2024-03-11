#!/bin/bash

set -o allexport
source .env
source .env.override
set +o allexport
if [[ $1 == 'up' ]]
then
    docker compose up -d;
else
    docker compose $1
fi
