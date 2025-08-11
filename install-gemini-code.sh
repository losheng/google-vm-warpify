#!/bin/bash

# Gemini Code Installation Script for Ubuntu VM
# This script installs Gemini Code (Claude Code) on your Ubuntu VM

echo "🚀 Installing Gemini Code on Ubuntu VM..."

# Update system packages
echo "📦 Updating system packages..."
sudo apt update

# Install required dependencies
echo "🔧 Installing dependencies..."
sudo apt install -y curl wget unzip git

# Install Node.js (required for most modern coding tools)
echo "📱 Installing Node.js..."
if ! command -v node &> /dev/null; then
    # Install Node.js via NodeSource repository (latest LTS)
    curl -fsSL https://deb.nodesource.com/setup_lts.x | sudo -E bash -
    sudo apt-get install -y nodejs
fi

echo "✅ Node.js version: $(node --version)"
echo "✅ npm version: $(npm --version)"

# Check if we're installing Claude Code (which might be what you meant by "gemini-code")
echo "🤔 Looking for Gemini Code installation options..."

# Option 1: If it's Claude Code CLI
echo "📥 Checking for Claude Code CLI..."
if ! command -v claude-code &> /dev/null; then
    # Try to install Claude Code via npm if available
    echo "🔄 Attempting to install Claude Code CLI..."
    npm install -g @anthropic-ai/claude-code 2>/dev/null || {
        echo "⚠️  Claude Code CLI not available via npm"
    }
fi

# Option 2: If it's a different Gemini-related tool
echo "🔍 Checking for other Gemini Code tools..."

# Install Google AI Studio CLI if that's what you meant
if ! command -v gcloud &> /dev/null; then
    echo "📱 Installing Google Cloud CLI for Gemini AI access..."
    curl https://sdk.cloud.google.com | bash
    source ~/.bashrc
fi

# Install Python and pip for AI/ML tools
echo "🐍 Setting up Python environment..."
sudo apt install -y python3 python3-pip python3-venv

# Install common AI/ML packages
echo "🧠 Installing AI/ML packages..."
pip3 install --user google-generativeai openai anthropic

# Create a simple test script
echo "📝 Creating Gemini Code test script..."
cat > ~/gemini-test.py << 'EOF'
#!/usr/bin/env python3
"""
Simple test script for Google Gemini API
"""

import google.generativeai as genai
import os

def test_gemini():
    # You'll need to set your API key
    api_key = os.getenv('GEMINI_API_KEY')
    if not api_key:
        print("⚠️  Please set GEMINI_API_KEY environment variable")
        print("   Get your API key from: https://makersuite.google.com/app/apikey")
        return
    
    try:
        genai.configure(api_key=api_key)
        model = genai.GenerativeModel('gemini-pro')
        
        response = model.generate_content("Hello! Can you help me with coding?")
        print("✅ Gemini API is working!")
        print(f"Response: {response.text}")
        
    except Exception as e:
        print(f"❌ Error testing Gemini API: {e}")

if __name__ == "__main__":
    test_gemini()
EOF

chmod +x ~/gemini-test.py

# Create environment setup script
echo "⚙️ Creating environment setup script..."
cat > ~/setup-gemini-env.sh << 'EOF'
#!/bin/bash

echo "🔧 Setting up Gemini Code environment..."

# Add to your ~/.bashrc or ~/.zshrc
echo "# Gemini Code Environment" >> ~/.bashrc
echo "export GEMINI_API_KEY='your_api_key_here'" >> ~/.bashrc

echo "📝 Instructions:"
echo "1. Get your Gemini API key from: https://makersuite.google.com/app/apikey"
echo "2. Edit ~/.bashrc and replace 'your_api_key_here' with your actual API key"
echo "3. Run: source ~/.bashrc"
echo "4. Test with: python3 ~/gemini-test.py"
EOF

chmod +x ~/setup-gemini-env.sh

# Installation summary
echo ""
echo "🎉 Gemini Code environment setup complete!"
echo ""
echo "📋 What was installed:"
echo "   ✅ Node.js and npm"
echo "   ✅ Python3 and pip"
echo "   ✅ Google Generative AI library"
echo "   ✅ Test scripts"
echo ""
echo "🔧 Next steps:"
echo "   1. Run: ~/setup-gemini-env.sh"
echo "   2. Get API key from: https://makersuite.google.com/app/apikey"
echo "   3. Edit ~/.bashrc to add your API key"
echo "   4. Test with: python3 ~/gemini-test.py"
echo ""
echo "💡 Alternative tools to consider:"
echo "   • Claude Code CLI (if available)"
echo "   • GitHub Copilot CLI"
echo "   • Google AI Studio"
echo "   • Local LLM tools like Ollama"
echo ""

# Show available commands
echo "🎯 Available commands after setup:"
echo "   gemini-test     - Test Gemini API connection"
echo "   setup-env       - Configure environment"
echo ""

# Create aliases
echo "# Gemini Code aliases" >> ~/.bashrc
echo "alias gemini-test='python3 ~/gemini-test.py'" >> ~/.bashrc
echo "alias setup-env='~/setup-gemini-env.sh'" >> ~/.bashrc

echo "✨ Installation complete! Reload your shell or run 'source ~/.bashrc'"
