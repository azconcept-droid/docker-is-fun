#!/bin/bash

docker compose -f ~/Documents/docker-is-fun/mysql-db/docker-compose.yml up -d
docker compose -f ~/Documents/docker-is-fun/mongo-db/compose.yml up -d
docker compose -f ~/Documents/docker-is-fun/redis/compose.yml up -d
