# =============================================================================
# Proxmox Provider Configuration
# =============================================================================

variable "proxmox_endpoint" {
  description = "Proxmox API endpoint URL"
  type        = string
}

variable "proxmox_api_token" {
  description = "Proxmox API token (format: user@realm!tokenid=secret)"
  type        = string
  sensitive   = true
}

variable "proxmox_insecure" {
  description = "Skip TLS verification for Proxmox API"
  type        = bool
  default     = false
}

# =============================================================================
# Global VM Configuration
# =============================================================================

variable "target_node" {
  description = "Proxmox node to deploy VMs on"
  type        = string
  default     = "pve"
}

variable "clone_template" {
  description = "Name of the Rocky Linux 10 template to clone"
  type        = string
  default     = "rocky10-template"
}

variable "disk_storage" {
  description = "Storage pool for VM disks"
  type        = string
  default     = "local-lvm"
}

variable "network_bridge" {
  description = "Network bridge for VMs"
  type        = string
  default     = "vmbr0"
}

# =============================================================================
# Network Configuration
# =============================================================================

variable "network_gateway" {
  description = "Default gateway for VMs"
  type        = string
  default     = "10.10.10.1"
}

variable "network_nameserver" {
  description = "DNS nameserver for VMs"
  type        = string
  default     = "10.10.10.1"
}

variable "network_domain" {
  description = "DNS search domain"
  type        = string
  default     = "home.local"
}

# =============================================================================
# Setup User Configuration
# =============================================================================

variable "bootstrap_user" {
  description = "Setup user for initial SSH access (created in Rocky Linux template)"
  type        = string
  default     = "setup"
}

variable "bootstrap_ssh_public_key" {
  description = "SSH public key for bootstrap user"
  type        = string
}

# =============================================================================
# VM Specifications
# =============================================================================

variable "vms" {
  description = "Map of VMs to create"
  type = map(object({
    vmid        = number
    ip_address  = string
    memory      = number
    disk_size   = number
    cpu_cores   = optional(number, 2)
    description = optional(string, "")
    tags        = optional(list(string), [])
  }))

  default = {
    idm = {
      vmid        = 111
      ip_address  = "10.10.10.11/24"
      memory      = 4096
      disk_size   = 40
      description = "FreeIPA Identity Management Server"
      tags        = ["infrastructure", "identity"]
    }
    vault = {
      vmid        = 113
      ip_address  = "10.10.10.13/24"
      memory      = 2048
      disk_size   = 40
      description = "HashiCorp Vault"
      tags        = ["infrastructure", "secrets"]
    }
    monitoring = {
      vmid        = 114
      ip_address  = "10.10.10.14/24"
      memory      = 4096
      disk_size   = 200
      description = "Monitoring Stack (Loki + Prometheus + Grafana)"
      tags        = ["infrastructure", "monitoring"]
    }
    db = {
      vmid        = 121
      ip_address  = "10.10.10.21/24"
      memory      = 4096
      disk_size   = 100
      description = "PostgreSQL 17 Database"
      tags        = ["applications", "database"]
    }
  }
}
