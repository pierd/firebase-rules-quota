#!/bin/bash

function delete_db() {
  local database=$1
  echo "Deleting database $database"
  npm exec firebase -- firestore:databases:delete --force $database
}

for i in {1..99}; do
  delete_db "db-$i"
done
echo "Done"
