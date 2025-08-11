#!/bin/bash

# Google Cloud VM Connection Script
# This script connects to the ls-test-instance VM with proper gcloud configuration

echo "🚀 Connecting to Google Cloud VM..."

# Set the Google Cloud project
echo "📋 Setting Google Cloud project..."
gcloud config set project hobby-project-299204

# Set the active account (if needed)
echo "👤 Ensuring correct account is active..."
gcloud config set account losheng@gmail.com

# Verify authentication (will prompt to login if needed)
echo "🔐 Verifying authentication..."
gcloud auth list --filter=status:ACTIVE --format="value(account)" | grep -q "losheng@gmail.com"
if [ $? -ne 0 ]; then
    echo "🔑 Authentication required. Opening browser..."
    gcloud auth login losheng@gmail.com
fi

# Check if the instance is running
echo "🔍 Checking instance status..."
INSTANCE_STATUS=$(gcloud compute instances describe ls-test-instance --zone=us-west1-a --format="value(status)" 2>/dev/null)

if [ "$INSTANCE_STATUS" != "RUNNING" ]; then
    echo "⚠️  Instance is not running (status: $INSTANCE_STATUS)"
    echo "🔄 Starting instance..."
    gcloud compute instances start ls-test-instance --zone=us-west1-a
    echo "⏳ Waiting for instance to start..."
    sleep 10
fi

# Connect via SSH with Warp subshell features
echo "🔗 Establishing SSH connection with Warp features..."
echo "💡 Use 'exit' to disconnect from the VM"
echo "🚀 Warp AI and features will be available in the remote session!"
echo "----------------------------------------"

# Use Warp's subshell feature to maintain Warp functionality
echo "Launching Warpified SSH session..."
gcloud compute ssh losheng@ls-test-instance \
    --zone=us-west1-a \
    --project=hobby-project-299204 \
    -- -t 'exec bash --login'

echo "👋 Disconnected from VM"
