#!/bin/bash

echo "Starting deployment..."

mkdir -p staging

cp dist/app.sh staging/app.sh

echo "Application copied to staging."

OUTPUT=$(sh staging/app.sh)

if [ "$OUTPUT" = "Hello from Jenkins - Auto Build Test" ]; then
    echo "Deployment successful!"
else
    echo "Deployment failed!"
    exit 1
fi
