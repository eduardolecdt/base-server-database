#!/bin/bash

mongosh $MONGO_INITDB_DATABASE \
  --eval "db.createUser({ user: '$MONGODB_APPLICATION_USER', pwd: '$MONGODB_APPLICATION_PASS', roles: [ { role: 'readWrite', db: '$MONGO_INITDB_DATABASE' } ] })"
