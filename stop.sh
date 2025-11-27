#!/bin/bash

(cd mongodb && docker-compose down)

echo 'y' | docker system prune
