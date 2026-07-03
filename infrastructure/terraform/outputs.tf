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
        infrastructure = {
          hosts = {
            "idm.${var.network_domain}" = {
              ansible_host = module.vm["idm"].ipv4_address
            }
            "vault.${var.network_domain}" = {
              ansible_host = module.vm["vault"].ipv4_address
            }
            "mon.${var.network_domain}" = {
              ansible_host = module.vm["monitoring"].ipv4_address
            }
          }
        }
        applications = {
          hosts = {
            "db.${var.network_domain}" = {
              ansible_host = module.vm["db"].ipv4_address
            }
          }
        }
        idm_servers = {
          hosts = {
            "idm.${var.network_domain}" = {}
          }
        }
        vault_servers = {
          hosts = {
            "vault.${var.network_domain}" = {}
          }
        }
        monitoring_servers = {
          hosts = {
            "mon.${var.network_domain}" = {}
          }
        }
        db_servers = {
          hosts = {
            "db.${var.network_domain}" = {}
          }
        }
        idm_clients = {
          hosts = {
            "vault.${var.network_domain}"   = {}
            "mon.${var.network_domain}"     = {}
            "db.${var.network_domain}"      = {}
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
