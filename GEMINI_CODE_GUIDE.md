# Gemini Code Installation and Usage Guide

This guide covers installing and using Gemini Code (Google's AI coding assistant) on your Google Cloud VM.

## 🚀 Quick Installation

### 1. Copy Installation Script to VM
```bash
# From your local machine, copy the script to the VM
scp install-gemini-code.sh losheng@$(gcloud compute instances describe ls-test-instance --zone=us-west1-a --format='value(networkInterfaces[0].accessConfigs[0].natIP)' --project=hobby-project-299204):~/
```

### 2. Connect to VM and Run Installation
```bash
# Connect to your VM
./warpify-vm.sh

# Run the installation script
chmod +x ~/install-gemini-code.sh
~/install-gemini-code.sh
```

---

## 📦 What Gets Installed

### Core Dependencies
- **Node.js & npm** - For JavaScript-based AI tools
- **Python3 & pip** - For Python-based AI libraries
- **Git, curl, wget** - Essential utilities

### AI Libraries
- **google-generativeai** - Official Google Gemini API library
- **openai** - OpenAI API library (for comparison/alternatives)
- **anthropic** - Claude API library (for comparison/alternatives)

### Helper Scripts
- **gemini-test.py** - Test script to verify Gemini API connection
- **setup-gemini-env.sh** - Environment configuration helper

---

## 🔧 Configuration

### 1. Get Your Gemini API Key
1. Visit [Google AI Studio](https://makersuite.google.com/app/apikey)
2. Sign in with your Google account
3. Create a new API key
4. Copy the key securely

### 2. Configure Environment Variables
```bash
# Edit your .bashrc file
nano ~/.bashrc

# Add your API key (replace 'your_actual_key_here' with your real key)
export GEMINI_API_KEY='your_actual_key_here'

# Save and reload
source ~/.bashrc
```

### 3. Test Installation
```bash
# Test Gemini API connection
gemini-test

# Or run directly
python3 ~/gemini-test.py
```

---

## 💻 Usage Examples

### Basic Python Usage
```python
import google.generativeai as genai
import os

# Configure with your API key
genai.configure(api_key=os.getenv('GEMINI_API_KEY'))

# Initialize the model
model = genai.GenerativeModel('gemini-pro')

# Generate code
response = model.generate_content("""
Write a Python function that calculates the factorial of a number recursively.
""")

print(response.text)
```

### Code Review Assistant
```python
def get_code_review(code):
    model = genai.GenerativeModel('gemini-pro')
    prompt = f"""
    Please review this code and suggest improvements:
    
    ```python
    {code}
    ```
    
    Focus on:
    - Code quality and readability
    - Performance optimizations
    - Best practices
    - Potential bugs
    """
    
    response = model.generate_content(prompt)
    return response.text

# Example usage
my_code = """
def bubble_sort(arr):
    n = len(arr)
    for i in range(n):
        for j in range(0, n-i-1):
            if arr[j] > arr[j+1]:
                arr[j], arr[j+1] = arr[j+1], arr[j]
    return arr
"""

review = get_code_review(my_code)
print(review)
```

### Debug Assistant
```python
def debug_code(code, error):
    model = genai.GenerativeModel('gemini-pro')
    prompt = f"""
    I'm getting an error with this code. Can you help me debug it?
    
    Code:
    ```python
    {code}
    ```
    
    Error:
    {error}
    
    Please explain what's wrong and how to fix it.
    """
    
    response = model.generate_content(prompt)
    return response.text
```

---

## 🎯 Advanced Features

### 1. Multi-turn Conversations
```python
# Start a chat session for ongoing conversation
model = genai.GenerativeModel('gemini-pro')
chat = model.start_chat(history=[])

# Send multiple messages
response1 = chat.send_message("I need help building a web scraper in Python")
print("AI:", response1.text)

response2 = chat.send_message("Make it handle rate limiting")
print("AI:", response2.text)

response3 = chat.send_message("Add error handling for network issues")
print("AI:", response3.text)
```

### 2. Code Generation with Context
```python
def generate_code_with_context(task, context=""):
    model = genai.GenerativeModel('gemini-pro')
    prompt = f"""
    Context: {context}
    
    Task: {task}
    
    Please provide:
    1. Clean, well-commented code
    2. Usage examples
    3. Any necessary imports
    4. Error handling where appropriate
    """
    
    response = model.generate_content(prompt)
    return response.text

# Example
context = "I'm building a REST API with Flask for a todo app"
task = "Create a route handler for updating a todo item"

code = generate_code_with_context(task, context)
print(code)
```

---

## 🔨 Integration with Development Workflow

### 1. Git Hook for Code Review
Create a pre-commit hook that uses Gemini for code review:

```bash
# Create .git/hooks/pre-commit
#!/bin/bash
python3 -c "
import subprocess
import google.generativeai as genai
import os

# Get staged files
result = subprocess.run(['git', 'diff', '--cached', '--name-only'], 
                       capture_output=True, text=True)
files = result.stdout.strip().split('\n')

# Review Python files
for file in files:
    if file.endswith('.py'):
        with open(file, 'r') as f:
            code = f.read()
        
        genai.configure(api_key=os.getenv('GEMINI_API_KEY'))
        model = genai.GenerativeModel('gemini-pro')
        
        review = model.generate_content(f'Review this code briefly: {code}')
        print(f'Review for {file}:')
        print(review.text)
        print('-' * 50)
"
```

### 2. VS Code Integration (if using code-server)
Install code-server for browser-based VS Code on your VM:

```bash
# Install code-server
curl -fsSL https://code-server.dev/install.sh | sh

# Start code-server
code-server --bind-addr 0.0.0.0:8080

# Access via browser at: http://your-vm-ip:8080
```

---

## 🛠️ Troubleshooting

### Common Issues

**API Key Not Working**
```bash
# Check if API key is set
echo $GEMINI_API_KEY

# Verify API key format (should start with 'AI...')
python3 -c "import os; print('Key starts correctly:', os.getenv('GEMINI_API_KEY', '').startswith('AI'))"
```

**ImportError: No module named 'google.generativeai'**
```bash
# Reinstall the package
pip3 install --user --upgrade google-generativeai
```

**Rate Limiting**
```python
import time

def safe_generate(model, prompt, max_retries=3):
    for attempt in range(max_retries):
        try:
            response = model.generate_content(prompt)
            return response.text
        except Exception as e:
            if "rate limit" in str(e).lower():
                wait_time = 2 ** attempt  # Exponential backoff
                print(f"Rate limited, waiting {wait_time} seconds...")
                time.sleep(wait_time)
            else:
                raise e
    return "Failed after max retries"
```

---

## 📚 Useful Commands

After installation, these aliases are available:

```bash
# Test Gemini API connection
gemini-test

# Set up environment variables
setup-env

# Start a Python session with Gemini
python3 -c "import google.generativeai as genai; import os; genai.configure(api_key=os.getenv('GEMINI_API_KEY')); print('Gemini ready!')"
```

---

## 🔄 Updates and Maintenance

### Keep Libraries Updated
```bash
# Update Python packages
pip3 install --user --upgrade google-generativeai openai anthropic

# Update Node.js packages (if using npm packages)
npm update -g
```

### Monitor API Usage
- Check your usage at [Google AI Studio Console](https://makersuite.google.com/app/apikey)
- Set up billing alerts if using paid tier
- Monitor rate limits and quotas

---

## 🚀 Next Steps

1. **Explore Advanced Features**: Look into function calling, embeddings, and multi-modal capabilities
2. **Build Custom Tools**: Create specialized coding assistants for your specific needs
3. **Integration**: Integrate Gemini into your existing development tools and workflows
4. **Experimentation**: Try different prompting strategies for better code generation

---

## 🔗 Useful Resources

- [Google AI Studio](https://makersuite.google.com/)
- [Gemini API Documentation](https://ai.google.dev/docs)
- [Python Client Library](https://github.com/google/generative-ai-python)
- [Best Practices Guide](https://ai.google.dev/docs/best_practices)

---

*Happy coding with AI assistance! 🤖✨*
