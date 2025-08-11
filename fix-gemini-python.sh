#!/bin/bash

# Fix Gemini Python Environment Script
# This script properly installs Python AI libraries in a virtual environment

echo "🔧 Fixing Gemini Python environment..."

# Create a Python virtual environment for AI tools
echo "📦 Creating Python virtual environment..."
python3 -m venv ~/.gemini-venv

# Activate the virtual environment and install packages
echo "📚 Installing AI libraries in virtual environment..."
source ~/.gemini-venv/bin/activate
pip install google-generativeai openai anthropic

# Create an improved test script that uses the virtual environment
echo "📝 Creating improved Gemini test script..."
cat > ~/gemini-test-fixed.py << 'EOF'
#!/usr/bin/env python3
"""
Gemini API Test Script (Virtual Environment Version)
"""

import sys
import os

# Add virtual environment to path
venv_path = os.path.expanduser("~/.gemini-venv/lib/python3.13/site-packages")
if venv_path not in sys.path:
    sys.path.insert(0, venv_path)

try:
    import google.generativeai as genai
    
    def test_gemini():
        # Check for API key
        api_key = os.getenv('GEMINI_API_KEY')
        if not api_key:
            print("⚠️  Please set GEMINI_API_KEY environment variable")
            print("   Get your API key from: https://makersuite.google.com/app/apikey")
            print("   Then run: export GEMINI_API_KEY='your_key_here'")
            return
        
        try:
            genai.configure(api_key=api_key)
            model = genai.GenerativeModel('gemini-pro')
            
            print("🧠 Testing Gemini API...")
            response = model.generate_content("Hello! Can you help me with coding?")
            print("✅ Gemini API is working!")
            print(f"Response: {response.text}")
            
        except Exception as e:
            print(f"❌ Error testing Gemini API: {e}")
            if "API_KEY" in str(e):
                print("   Make sure your API key is correct and active")
            elif "quota" in str(e).lower():
                print("   You may have exceeded your API quota")

    if __name__ == "__main__":
        test_gemini()
        
except ImportError as e:
    print(f"❌ Import error: {e}")
    print("   Run this script to fix the environment:")
    print("   source ~/.gemini-venv/bin/activate")
    print("   pip install google-generativeai")
EOF

chmod +x ~/gemini-test-fixed.py

# Create a convenient wrapper script
echo "🚀 Creating convenient wrapper script..."
cat > ~/gemini << 'EOF'
#!/bin/bash
# Gemini AI Wrapper Script
# Automatically activates virtual environment and runs Gemini tools

source ~/.gemini-venv/bin/activate
python3 ~/gemini-test-fixed.py "$@"
EOF

chmod +x ~/gemini

# Create environment setup for zsh
echo "⚙️ Updating shell configuration..."
cat >> ~/.zshrc << 'EOF'

# Gemini Code Environment
export GEMINI_API_KEY='your_api_key_here'
alias gemini-test='source ~/.gemini-venv/bin/activate && python3 ~/gemini-test-fixed.py'
alias gemini-env='source ~/.gemini-venv/bin/activate'
alias gemini='~/gemini'

echo "✨ Gemini Code environment ready!"
echo "   Set your API key: export GEMINI_API_KEY='your_key'"
echo "   Test with: gemini-test"
EOF

# Deactivate virtual environment
deactivate

echo ""
echo "🎉 Gemini Python environment fixed!"
echo ""
echo "📋 What was set up:"
echo "   ✅ Python virtual environment at ~/.gemini-venv"
echo "   ✅ Google Generative AI library installed"
echo "   ✅ Improved test script: ~/gemini-test-fixed.py"
echo "   ✅ Convenient wrapper: ~/gemini"
echo "   ✅ Shell aliases configured"
echo ""
echo "🔧 Next steps:"
echo "   1. Get your API key: https://makersuite.google.com/app/apikey"
echo "   2. Set it: export GEMINI_API_KEY='your_actual_key'"
echo "   3. Test: gemini-test"
echo "   4. Or use: ~/gemini"
echo ""
echo "💡 Available commands:"
echo "   gemini-test  - Test Gemini API"
echo "   gemini-env   - Activate Python environment"
echo "   gemini       - Direct Gemini wrapper"
echo ""

echo "✨ Reload your shell: exec zsh"
