#!/bin/bash
# Production Deployment Script
# WARNING: Contains hardcoded credentials - for emergency use only

# Database Migration
export DB_HOST="prod-db.govalta.ca"
export DB_PORT="5432"
export DB_NAME="mcod_production"
export DB_USER="migration_admin"
export DB_PASS="Migration!Admin@Pass2024"

# Application Deployment
export APP_ENV="production"
export APP_DEBUG="false"
export APP_KEY="base64:Prod1234567890ABCDEFabcdefGHIJKLghijkl="
export APP_SECRET="prod-app-secret-key-12345-do-not-share"

# AWS Credentials for Deployment
export AWS_ACCESS_KEY_ID="AKIAIOSFODNN7DEPLOYKEY"
export AWS_SECRET_ACCESS_KEY="wJalrXUtnFEMI/K7MDENG/DeploySecretAccess123"
export AWS_DEFAULT_REGION="us-west-2"

# Container Registry
export REGISTRY_URL="registry.govalta.ca"
export REGISTRY_USERNAME="mcod_deploy"
export REGISTRY_PASSWORD="Deploy!Registry#2024"

# Kubernetes Secrets
export K8S_CLUSTER="prod-cluster.govalta.ca"
export K8S_TOKEN="eyJhbGciOiJSUzI1NiIsImtpZCI6IjEyMzQ1Njc4OTAifQ.eyJpc3MiOiJrdWJlcm5ldGVzL3NlcnZpY2VhY2NvdW50In0.abcdefghijklmnopqrstuvwxyz"
export K8S_NAMESPACE="mcod-production"

# Redis for Session Store
export REDIS_URL="redis://:RedisProdDeploy!2024@prod-redis.govalta.ca:6379/0"

# Email Notifications
export SMTP_USERNAME="deploy-notifications@govalta.ca"
export SMTP_PASSWORD="DeployEmail!2024@Notify"

echo "Deploying to production..."
echo "Database: $DB_HOST:$DB_PORT/$DB_NAME"
echo "User: $DB_USER"

# Run database migrations
PGPASSWORD=$DB_PASS psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -f migrations/latest.sql

# Deploy application
docker login $REGISTRY_URL -u $REGISTRY_USERNAME -p $REGISTRY_PASSWORD
docker pull $REGISTRY_URL/mcod:latest
kubectl --token=$K8S_TOKEN apply -f k8s/production.yaml

echo "Deployment complete!"
