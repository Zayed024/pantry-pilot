#!/bin/bash
# PantryPilot - Cloud Run Deployment Script
# Run this from Google Cloud Shell after uploading the project files.
#
# Prerequisites:
#   - AlloyDB cluster + instance already running
#   - schema.sql and seed_data.sql already executed in AlloyDB Studio
#   - Gemini model registered via google_ml.create_model in AlloyDB Studio

set -e

# ============================================
# CONFIG — edit these values
# ============================================
PROJECT_ID="responsive-amp-438114-j0"
REGION="us-central1"                    # Must match your AlloyDB region
SERVICE_NAME="pantry-pilot"
ALLOYDB_IP="REPLACE_WITH_ALLOYDB_PRIVATE_IP"  # e.g. 10.x.x.x
DB_USER="postgres"
DB_PASS="alloydb"                       # Your AlloyDB password
DB_NAME="postgres"
VPC_NETWORK="default"                   # Your VPC network name
CONNECTOR_NAME="pantry-vpc-connector"

# ============================================
# STEP 1: Set project
# ============================================
echo ">>> Setting project to ${PROJECT_ID}"
gcloud config set project ${PROJECT_ID}

# ============================================
# STEP 2: Enable required APIs
# ============================================
echo ">>> Enabling APIs..."
gcloud services enable \
    run.googleapis.com \
    cloudbuild.googleapis.com \
    vpcaccess.googleapis.com \
    artifactregistry.googleapis.com

# ============================================
# STEP 3: Create VPC Connector (for Cloud Run -> AlloyDB)
# Skip if you already have one
# ============================================
echo ">>> Creating VPC connector (if not exists)..."
gcloud compute networks vpc-access connectors create ${CONNECTOR_NAME} \
    --region=${REGION} \
    --network=${VPC_NETWORK} \
    --range="10.8.0.0/28" \
    --min-instances=2 \
    --max-instances=3 \
    2>/dev/null || echo "VPC connector already exists, skipping."

# ============================================
# STEP 4: Build and deploy to Cloud Run
# ============================================
DATABASE_URL="postgresql+pg8000://${DB_USER}:${DB_PASS}@${ALLOYDB_IP}:5432/${DB_NAME}"

echo ">>> Deploying to Cloud Run..."
gcloud run deploy ${SERVICE_NAME} \
    --source=. \
    --region=${REGION} \
    --platform=managed \
    --allow-unauthenticated \
    --vpc-connector=${CONNECTOR_NAME} \
    --set-env-vars="DATABASE_URL=${DATABASE_URL},GEMINI_MODEL_ID=gemini-3-flash-preview" \
    --min-instances=0 \
    --max-instances=3 \
    --memory=512Mi \
    --cpu=1 \
    --port=8080

# ============================================
# DONE
# ============================================
echo ""
echo "============================================"
echo "  PantryPilot deployed successfully!"
echo "============================================"
gcloud run services describe ${SERVICE_NAME} --region=${REGION} --format="value(status.url)"
