#!/bin/bash

#
# IMPORTS
#

_SCRIPTS_DIR="$(dirname $(dirname $(realpath $0)))/helpers"
source "$_SCRIPTS_DIR"/docker-login.sh || exit 1

mkdir -p /var
mkdir -p /var/mongodb
mkdir -p /var/mongodb/db
mkdir -p /var/mongodb/initdb.d

#
# SYSTEM
#

docker_login

cp mongo.config.sh /var/mongodb/initdb.d/ 2>/dev/null

docker-compose up -d mongodb
docker-compose up -d mongodb-backup
