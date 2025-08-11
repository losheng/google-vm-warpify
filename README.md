# Google Cloud VM Connection Scripts

This directory contains scripts and utilities for connecting to Google Cloud VMs with enhanced Warp Terminal features.

## 📁 Files Overview

### 🔧 Connection Scripts

| File | Description | Usage |
|------|-------------|-------|
| `connect-to-vm.sh` | Standard SSH connection script | `./connect-to-vm.sh` |
| `warpify-vm.sh` | **Warpified connection with full Warp features** | `./warpify-vm.sh` |
| `vm-aliases.sh` | Convenient shell aliases for all VM operations | `source vm-aliases.sh` |

### 📚 Documentation

| File | Description |
|------|-------------|
| `README.md` | This documentation file |

---

## 🚀 Quick Start

### 1. Load Aliases (Recommended)
```bash
source vm-aliases.sh
```

### 2. Connect to Your VM
```bash
# Warpified connection (recommended)
wvm

# Or standard connection
vm
```

---

## 📖 Detailed Script Documentation

### `connect-to-vm.sh` - Standard Connection Script

**Purpose**: Establishes a standard SSH connection to the Google Cloud VM.

**Features**:
- ✅ Automatic Google Cloud project configuration
- ✅ Account authentication verification
- ✅ VM status checking and auto-start
- ✅ Clean connection management

**Target VM**: `ls-test-instance` in project `hobby-project-299204` (us-west1-a)

**Usage**:
```bash
./connect-to-vm.sh
```

---

### `warpify-vm.sh` - Standard Warp SSH Connection

**Purpose**: Connects to the VM using standard SSH while maintaining Warp's local terminal features.

**Important Note**: True "Warpification" (having Warp AI, command palette, etc. work inside SSH sessions) is limited because SSH runs a shell on the remote machine. Warp's features are local to your terminal.

**What you get**:
- ✅ All features from standard connection script  
- ✅ **Warp's local features** (AI assistant works for local commands before/after SSH)
- ✅ **Beautiful Warp UI** for the SSH connection itself
- ✅ **Standard SSH session** on the remote VM

**Usage**:
```bash
./warpify-vm.sh
```

### `enhanced-vm.sh` - Enhanced Remote Terminal ⭐

**Purpose**: Connects to the VM and sets up an enhanced remote terminal experience with better tools.

**Features**:
- ✅ All standard connection features
- ✅ **Auto-installs enhanced terminal tools** (zsh, tmux, htop, tree, etc.)
- ✅ **Oh My Zsh** for better shell experience
- ✅ **256-color terminal support**
- ✅ **Better remote development environment**

**Usage**:
```bash
./enhanced-vm.sh
```

---

### `vm-aliases.sh` - Shell Aliases Configuration

**Purpose**: Provides convenient shell aliases for quick VM operations.

**Usage**:
```bash
source vm-aliases.sh
```

**Available Aliases**:

#### 🔗 Connection Aliases
| Alias | Command | Description |
|-------|---------|-------------|
| `vm` | `./connect-to-vm.sh` | Standard VM connection |
| `connect-vm` | `./connect-to-vm.sh` | Alternative standard connection |
| `wvm` | `./warpify-vm.sh` | **Warpified connection (recommended)** |
| `warp-vm` | `./warpify-vm.sh` | Alternative Warpified connection |

#### ⚙️ Management Aliases
| Alias | Description |
|-------|-------------|
| `vm-status` | Check if VM is running |
| `vm-start` | Start the VM |
| `vm-stop` | Stop the VM |
| `vm-ip` | Get VM's external IP address |

---

## 🎯 Usage Examples

### Basic Connection
```bash
# Load aliases
source vm-aliases.sh

# Connect with full Warp features
wvm
```

### VM Management
```bash
# Check VM status
vm-status

# Start VM if stopped
vm-start

# Get VM IP
vm-ip

# Stop VM when done
vm-stop
```

### Working Session Example
```bash
# 1. Load aliases
source vm-aliases.sh

# 2. Check if VM is running
vm-status

# 3. Connect with Warp features
wvm

# 4. Work on the remote VM (with full Warp features!)
#    - Use Ctrl+` for AI assistant
#    - Use Ctrl+Shift+R for command palette
#    - Enjoy syntax highlighting and smart suggestions

# 5. Exit when done
exit

# 6. Optionally stop VM to save costs
vm-stop
```

---

## ⚡ Key Features

### Standard Connection (`vm`)
- Fast SSH connection
- Automatic authentication
- VM auto-start capability
- Clean session management

### Warpified Connection (`wvm`) ⭐
- **All standard features PLUS:**
- Warp AI Assistant in remote session
- Command palette and shortcuts
- Beautiful terminal UI with syntax highlighting
- Block-based command execution
- Smart command suggestions
- Full Warp Terminal experience remotely

---

## 🔧 VM Configuration

**Target VM Details**:
- **Instance Name**: `ls-test-instance`
- **Project**: `hobby-project-299204`
- **Zone**: `us-west1-a`
- **Account**: `losheng@gmail.com`

---

## 💡 Tips & Best Practices

### 🎯 Recommended Workflow
1. Always use `wvm` (Warpified connection) for the best experience
2. Load aliases once per session: `source vm-aliases.sh`
3. Check VM status before connecting: `vm-status`
4. Stop VM when not in use to save costs: `vm-stop`

### ⌨️ Warp Shortcuts in Remote Session
- `Ctrl+`` - Open Warp AI Assistant
- `Ctrl+Shift+R` - Open Command Palette
- `Ctrl+Shift+P` - Open Warp Settings
- All standard Warp features work seamlessly!

### 🔐 Authentication
- Scripts automatically handle Google Cloud authentication
- Will prompt for login if credentials are expired
- Uses `losheng@gmail.com` account by default

---

## 🚀 Getting Started

1. **First time setup**:
   ```bash
   # Navigate to this directory
   cd ~/Documents/Dev/google-vm
   
   # Make scripts executable (if not already)
   chmod +x *.sh
   
   # Load aliases
   source vm-aliases.sh
   ```

2. **Connect to your VM**:
   ```bash
   wvm  # Warpified connection with full features
   ```

3. **Enjoy coding on your remote VM with full Warp Terminal capabilities!** 🎉

---

## 📞 Troubleshooting

### Common Issues

**VM not starting**: Check `vm-status` and manually start with `vm-start`

**Authentication errors**: Scripts will automatically prompt for re-authentication

**Connection timeouts**: Ensure VM is in RUNNING state with `vm-status`

**Missing Warp features in remote session**: Use `wvm` instead of `vm` for Warpified connection

---

## 🔄 Updates & Maintenance

To update VM configuration, edit the target variables in:
- `connect-to-vm.sh` 
- `warpify-vm.sh`
- `vm-aliases.sh`

Current configuration targets:
- Project: `hobby-project-299204`
- Instance: `ls-test-instance`  
- Zone: `us-west1-a`
- Account: `losheng@gmail.com`

---

*Happy coding with Warp! 🚀*
