# Firebase Rules Quota Test

This is a test project to investigate the quota limits of Firebase Rules.

## Running the test

1. Run `npm install` to install the dependencies.
2. Run `./create-dbs.sh` to create the databases.
3. Run `./deploy-rules.sh` to deploy the rules and repeat this step until the quota is reached.
4. (Optional) Run `./delete-dbs.sh` to delete the databases.

## Running the test with a temporary database

1. Run `./deploy-rules-temp-db.sh` to deploy the rules and repeat this step until the quota is reached.
