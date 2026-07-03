# =============================================================================
# VM Outputs
# =============================================================================

output "vm_ids" {
  description = "Map of VM names to their VMIDs"
  value = {
    for name, vm in module.vm : name => vm.vm_id
  }
}

output "vm_ips" {
  description = "Map of VM names to their IP addresses"
  value = {
    for name, vm in module.vm : name => vm.ipv4_address
  }
}

# =============================================================================
# Ansible Inventory Output
# =============================================================================

output "ansible_inventory" {
  description = "Generated Ansible inventory in YAML format"
  value = yamlencode({
    all = {
      children = {
        applications = {
          hosts = {
            for name, vm in module.vm : "${name}.${var.network_domain}" => {
              ansible_host = vm.ipv4_address
            }
          }
        }
        idm_clients = {
          hosts = {
            for name, vm in module.vm : "${name}.${var.network_domain}" => {}
          }
        }
      }
    }
  })
}

# =============================================================================
# Connection Information
# =============================================================================

output "ssh_connection_commands" {
  description = "SSH commands to connect to each VM"
  value = {
    for name, vm in module.vm : name => "ssh ${var.bootstrap_user}@${vm.ipv4_address}"
  }
}
