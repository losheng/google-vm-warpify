#!/bin/bash

# Warpified Google Cloud VM Connection Script
# This script connects to the VM and enables Warp features in the remote session

echo "🚀 Connecting to Google Cloud VM with Warp features..."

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

# Create a Warpified connection
echo "🔗 Establishing Warpified SSH connection..."
echo "✨ Warp AI, command palette, and all features will be available!"
echo "💡 Use Ctrl+Shift+R for command palette, Ctrl+\` for AI assistant"
echo "💡 Use 'exit' to disconnect from the VM"
echo "----------------------------------------"

# Start Warp subshell with SSH connection
# This approach creates a local subshell that then connects to SSH,
# maintaining Warp features throughout the session

# Create a temporary script to run inside the Warp subshell
TEMP_SCRIPT=$(mktemp)
cat > "$TEMP_SCRIPT" << 'WARP_EOF'
#!/bin/bash
echo "Starting Warpified SSH session..."
gcloud compute ssh losheng@ls-test-instance --zone=us-west1-a --project=hobby-project-299204
echo "SSH session ended."
WARP_EOF
chmod +x "$TEMP_SCRIPT"

# Execute the SSH connection within a Warp-aware environment
# The key is to run this in a way that Warp recognizes as a subshell
bash "$TEMP_SCRIPT"

# Clean up
rm -f "$TEMP_SCRIPT"
echo "👋 Disconnected from VM"
