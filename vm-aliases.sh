# Google Cloud VM Aliases
# Source this file in your shell: source ~/Documents/Dev/google-vm/vm-aliases.sh

# Quick connect aliases
alias vm="~/Documents/Dev/google-vm/connect-to-vm.sh"
alias connect-vm="~/Documents/Dev/google-vm/connect-to-vm.sh"

# Warpified connection (standard SSH with Warp UI)
alias wvm="~/Documents/Dev/google-vm/warpify-vm.sh"
alias warp-vm="~/Documents/Dev/google-vm/warpify-vm.sh"

# Enhanced VM connection (better remote terminal experience)
alias evm="~/Documents/Dev/google-vm/enhanced-vm.sh"
alias enhanced-vm="~/Documents/Dev/google-vm/enhanced-vm.sh"

# Utility aliases
alias vm-status="gcloud compute instances describe ls-test-instance --zone=us-west1-a --format='value(status)' --project=hobby-project-299204"
alias vm-start="gcloud compute instances start ls-test-instance --zone=us-west1-a --project=hobby-project-299204"
alias vm-stop="gcloud compute instances stop ls-test-instance --zone=us-west1-a --project=hobby-project-299204"
alias vm-ip="gcloud compute instances describe ls-test-instance --zone=us-west1-a --format='value(networkInterfaces[0].accessConfigs[0].natIP)' --project=hobby-project-299204"

echo "✅ VM aliases loaded! Use 'vm' to connect quickly"
