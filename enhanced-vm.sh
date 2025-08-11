#!/bin/bash

# Enhanced VM Connection Script
# This script connects to the VM and sets up an enhanced terminal experience
# Note: True "Warpification" requires local terminal features, but we can
# enhance the remote experience with better tools and configuration

echo "🚀 Connecting to Google Cloud VM with enhanced terminal experience..."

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

# Create enhanced SSH connection with better terminal setup
echo "🔗 Establishing enhanced SSH connection..."
echo "✨ Enhanced terminal with better tools and configuration!"
echo "💡 The remote shell will have improved features installed"
echo "💡 Use 'exit' to disconnect from the VM"
echo "----------------------------------------"

# Connect with enhanced terminal settings
# This ensures proper terminal emulation and color support
gcloud compute ssh losheng@ls-test-instance \
    --zone=us-west1-a \
    --project=hobby-project-299204 \
    -- -t "
        # Set up enhanced terminal environment
        export TERM=xterm-256color
        export COLORTERM=truecolor
        
        # If this is the first connection, set up the environment
        if [ ! -f ~/.vm_enhanced_setup ]; then
            echo '🔧 First-time setup: Installing enhanced terminal tools...'
            
            # Install common terminal enhancements
            sudo apt update >/dev/null 2>&1
            sudo apt install -y zsh tmux htop git vim neofetch tree >/dev/null 2>&1
            
            # Install Oh My Zsh for better shell experience
            if [ ! -d ~/.oh-my-zsh ]; then
                sh -c \"\$(curl -fsSL https://raw.github.com/ohmyzsh/ohmyzsh/master/tools/install.sh)\" \"\" --unattended >/dev/null 2>&1
            fi
            
            # Mark setup as complete
            touch ~/.vm_enhanced_setup
            echo '✅ Enhanced terminal setup complete!'
        fi
        
        # Start an enhanced session
        echo '🎯 Enhanced terminal session active!'
        echo 'Available tools: htop, tree, neofetch, tmux, enhanced vim'
        
        # Start zsh if available, otherwise bash
        if command -v zsh >/dev/null 2>&1; then
            exec zsh
        else
            exec bash --login
        fi
    "

echo "👋 Disconnected from VM"
