#!/bin/bash

docker compose -f ~/Documents/docker-is-fun/mysql-db/docker-compose.yml down -v
docker compose -f ~/Documents/docker-is-fun/mongo-db/compose.yml down -v
docker compose -f ~/Documents/docker-is-fun/redis/compose.yml down -v
