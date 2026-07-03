#!/bin/bash
# =============================================================================
# Clean Script - Remove session/state files for fresh start
# =============================================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Cleaning session-related files..."

# Infrastructure Terraform
echo "Cleaning infrastructure/terraform..."
rm -rf "${SCRIPT_DIR}/infrastructure/terraform/.terraform" 2>/dev/null
rm -f "${SCRIPT_DIR}/infrastructure/terraform/.terraform.lock.hcl" 2>/dev/null
rm -f "${SCRIPT_DIR}/infrastructure/terraform/terraform.tfstate" 2>/dev/null
rm -f "${SCRIPT_DIR}/infrastructure/terraform/terraform.tfstate.backup" 2>/dev/null
rm -f "${SCRIPT_DIR}/infrastructure/terraform/terraform.tfvars" 2>/dev/null
find "${SCRIPT_DIR}/infrastructure/terraform" -name "*.tfstate*" -delete 2>/dev/null
find "${SCRIPT_DIR}/infrastructure/terraform" -name "*.tfplan" -delete 2>/dev/null
find "${SCRIPT_DIR}/infrastructure/terraform" -name "crash.log" -delete 2>/dev/null

# Infrastructure Ansible
echo "Cleaning infrastructure/ansible..."
rm -rf "${SCRIPT_DIR}/infrastructure/ansible/.ansible_cache" 2>/dev/null
rm -rf "${SCRIPT_DIR}/infrastructure/ansible/.ansible" 2>/dev/null
rm -f "${SCRIPT_DIR}/infrastructure/ansible/inventory/hosts.yml" 2>/dev/null
rm -f "${SCRIPT_DIR}/infrastructure/ansible/inventory/group_vars/all/vault.yml" 2>/dev/null
rm -f "${SCRIPT_DIR}/infrastructure/ansible/inventory/group_vars/all/network.yml" 2>/dev/null
rm -f "${SCRIPT_DIR}/infrastructure/ansible/inventory/group_vars/all/versions.yml" 2>/dev/null
find "${SCRIPT_DIR}/infrastructure/ansible" -name "*.retry" -delete 2>/dev/null

# Applications Terraform
echo "Cleaning applications/terraform..."
rm -rf "${SCRIPT_DIR}/applications/terraform/.terraform" 2>/dev/null
rm -f "${SCRIPT_DIR}/applications/terraform/.terraform.lock.hcl" 2>/dev/null
rm -f "${SCRIPT_DIR}/applications/terraform/terraform.tfstate" 2>/dev/null
rm -f "${SCRIPT_DIR}/applications/terraform/terraform.tfstate.backup" 2>/dev/null
rm -f "${SCRIPT_DIR}/applications/terraform/terraform.tfvars" 2>/dev/null
find "${SCRIPT_DIR}/applications/terraform" -name "*.tfstate*" -delete 2>/dev/null
find "${SCRIPT_DIR}/applications/terraform" -name "*.tfplan" -delete 2>/dev/null
find "${SCRIPT_DIR}/applications/terraform" -name "crash.log" -delete 2>/dev/null

# Applications Ansible
echo "Cleaning applications/ansible..."
rm -rf "${SCRIPT_DIR}/applications/ansible/.ansible_cache" 2>/dev/null
rm -rf "${SCRIPT_DIR}/applications/ansible/.ansible" 2>/dev/null
rm -f "${SCRIPT_DIR}/applications/ansible/inventory/hosts.yml" 2>/dev/null
rm -f "${SCRIPT_DIR}/applications/ansible/inventory/group_vars/all/vault.yml" 2>/dev/null
rm -f "${SCRIPT_DIR}/applications/ansible/inventory/group_vars/all/network.yml" 2>/dev/null
find "${SCRIPT_DIR}/applications/ansible" -name "*.retry" -delete 2>/dev/null

echo "Done. All session and configuration files removed."
