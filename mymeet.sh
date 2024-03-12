#!/bin/bash

set -o allexport
source .env
source .env.override
set +o allexport
docker compose ${@:1}
