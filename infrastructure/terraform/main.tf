terraform {
  required_version = ">= 1.5.0"

  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.50"
    }
  }
}

# =============================================================================
# Provider Configuration
# =============================================================================

provider "proxmox" {
  endpoint  = var.proxmox_endpoint
  api_token = var.proxmox_api_token
  insecure  = var.proxmox_insecure

  ssh {
    agent = true
  }
}

# =============================================================================
# Local Variables
# =============================================================================

locals {
  vm_hostnames = {
    idm        = "idm.${var.network_domain}"
    vault      = "vault.${var.network_domain}"
    monitoring = "mon.${var.network_domain}"
    db         = "db.${var.network_domain}"
  }

  common_tags = ["terraform", "rocky10"]
}

# =============================================================================
# Virtual Machines
# =============================================================================

module "vm" {
  source   = "./modules/proxmox-vm"
  for_each = var.vms

  vm_name        = local.vm_hostnames[each.key]
  vm_id          = each.value.vmid
  target_node    = var.target_node
  clone_template = var.clone_template
  description    = each.value.description
  tags           = concat(local.common_tags, each.value.tags)

  cpu_cores    = each.value.cpu_cores
  memory       = each.value.memory
  disk_size    = each.value.disk_size
  disk_storage = var.disk_storage

  network_bridge = var.network_bridge
  ip_address     = each.value.ip_address
  gateway        = var.network_gateway
  nameserver     = var.network_nameserver
  searchdomain   = var.network_domain

  ssh_user       = var.bootstrap_user
  ssh_public_key = var.bootstrap_ssh_public_key
}
