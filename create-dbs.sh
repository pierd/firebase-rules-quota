#!/bin/bash

function create_db() {
  local database=$1
  echo "Creating database $database"
  npm exec firebase -- firestore:databases:create --location eur3 $database
}

for i in {1..99}; do
  create_db "db-$i"
done
echo "Done"
