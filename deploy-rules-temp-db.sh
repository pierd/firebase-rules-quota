#!/bin/bash

function deploy_rules() {
  local database=$1
  echo "Deploying rules to database $database"
  jq --arg database "$database" '.firestore.database = $database' firebase.json > firebase.json.new
  mv firebase.json.new firebase.json
  sed 's/TIMESTAMP/'$(date +%s)'/' firestore.rules.template > firestore.rules
  npm exec firebase -- firestore:databases:create --location eur3 $database
  npm exec firebase -- deploy --only firestore:rules
  npm exec firebase -- firestore:databases:delete --force $database
  sleep 0.5
}

while true; do
  db="db-$(date +%s)"
  deploy_rules $db
done
