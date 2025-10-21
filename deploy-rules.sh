#!/bin/bash

function deploy_rules() {
  local database=$1
  echo "Deploying rules to database $database"
  jq --arg database "$database" '.firestore.database = $database' firebase.json > firebase.json.new
  mv firebase.json.new firebase.json
  cp firestore.rules firestore.rules.orig
  sed -i '' 's/TIMESTAMP/'$(date +%s)'/' firestore.rules
  npm exec firebase -- deploy --only firestore:rules
  mv firestore.rules.orig firestore.rules
  sleep 0.5
}

while true; do
  deploy_rules "(default)"
  for i in {1..99}; do
    deploy_rules "db-$i"
  done
done
