variable "vm_name" {
  description = "Name of the virtual machine"
  type        = string
}

variable "vm_id" {
  description = "VM ID in Proxmox"
  type        = number
}

variable "target_node" {
  description = "Proxmox node to deploy on"
  type        = string
}

variable "clone_template" {
  description = "Name of the template to clone"
  type        = string
}

variable "description" {
  description = "VM description"
  type        = string
  default     = ""
}

variable "tags" {
  description = "Tags to apply to the VM"
  type        = list(string)
  default     = []
}

variable "cpu_cores" {
  description = "Number of CPU cores"
  type        = number
  default     = 2
}

variable "cpu_sockets" {
  description = "Number of CPU sockets"
  type        = number
  default     = 1
}

variable "memory" {
  description = "Memory in MB"
  type        = number
  default     = 4096
}

variable "disk_size" {
  description = "Disk size in GB"
  type        = number
  default     = 40
}

variable "disk_storage" {
  description = "Storage pool for disk"
  type        = string
  default     = "local-lvm"
}

variable "network_bridge" {
  description = "Network bridge"
  type        = string
  default     = "vmbr0"
}

variable "ip_address" {
  description = "Static IP address in CIDR notation"
  type        = string
}

variable "gateway" {
  description = "Network gateway"
  type        = string
}

variable "nameserver" {
  description = "DNS nameserver"
  type        = string
}

variable "searchdomain" {
  description = "DNS search domain"
  type        = string
  default     = ""
}

variable "ssh_user" {
  description = "SSH user for cloud-init"
  type        = string
  default     = "setup"
}

variable "ssh_public_key" {
  description = "SSH public key for cloud-init"
  type        = string
}

variable "onboot" {
  description = "Start VM on host boot"
  type        = bool
  default     = true
}

variable "started" {
  description = "Start VM after creation"
  type        = bool
  default     = true
}
