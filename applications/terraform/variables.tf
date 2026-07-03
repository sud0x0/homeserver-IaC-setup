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
  description = "DNS nameserver (should point to IdM server)"
  type        = string
  default     = "10.10.10.11"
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
  description = "Setup user for initial SSH access"
  type        = string
  default     = "setup"
}

variable "bootstrap_ssh_public_key" {
  description = "SSH public key for bootstrap user"
  type        = string
}

# =============================================================================
# Application VMs
# =============================================================================

variable "vms" {
  description = "Map of application VMs to create"
  type = map(object({
    vmid        = number
    ip_address  = string
    memory      = number
    disk_size   = number
    cpu_cores   = optional(number, 2)
    description = optional(string, "")
    tags        = optional(list(string), [])
  }))

  default = {}
}
