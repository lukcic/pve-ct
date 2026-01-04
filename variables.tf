variable "hostname" {
  type        = string
  description = "The container's hostname."
  validation {
    condition     = length(var.hostname) > 0
    error_message = "The hostname must not be empty."
  }
}

variable "hardware" {
  type = object({
    cores  = optional(number, 2)
    memory = optional(number, 1024)
    swap   = optional(number, 1024)
  })
  description = "Defines the container's hardware resources."
  default     = {}
  validation {
    condition     = var.hardware.cores > 0
    error_message = "The number of cores must be greater than 0."
  }
  validation {
    condition     = var.hardware.memory > 0
    error_message = "The memory must be greater than 0."
  }
  validation {
    condition     = var.hardware.swap >= 0
    error_message = "The swap must be greater than or equal to 0."
  }
}

variable "target_node" {
  type        = string
  description = "The Proxmox node to deploy the container to."
}

variable "ostemplate" {
  type        = string
  description = "The Proxmox template to use for the container."
  default     = "local:vztmpl/ubuntu-22.04-standard_22.04-1_amd64.tar.zst"
}

variable "container_password" {
  type        = string
  description = "The password for the root user of the container."
  sensitive   = true
}

variable "container_id" {
  type        = number
  description = "The unique ID of the container."
}

variable "searchdomain" {
  type        = string
  description = "The search domain for the container."
  default     = "lukcic.net"
}

variable "network" {
  type = list(object({
    name   = optional(string, "eth0")
    bridge = optional(string, "vmbr254")
    ip     = optional(string, "dhcp")
    gw     = optional(string)
    tag    = optional(string)
    dns    = optional(string)
  }))
  description = "The network configuration for the container."
}

variable "mountpoint" {
  type = list(object({
    storage = string
    volume  = string
    mp      = string
    size    = string
  }))
  description = "The mount point configuration for the container."
  default     = []
}

variable "settings" {
  type = object({
    onboot       = optional(bool, true)
    unprivileged = optional(bool, true)
    start        = optional(bool, true)
    protection   = optional(bool, true)
    nesting      = optional(bool, true)
    mount        = optional(string, "")
  })
  description = "The settings for the container."
  default     = {}
}

variable "ssh_public_keys" {
  type        = string
  description = "The path to the SSH public keys file."
}

variable "rootfs" {
  type = object({
    storage = string
    size    = string

  })
  description = "The root filesystem configuration for the container."
  default = {
    storage = "local-zfs"
    size    = "10G"
  }
}

variable "ssh_conn_private_key" {
  type        = string
  description = "The path to the SSH private key file for the provisioner connection."
  sensitive   = true
}

variable "remote_provisioner_commands" {
  type        = list(string)
  description = "The list of commands to be executed by the remote provisioner."
  default     = []
}

variable "local_provisioner" {
  type = object({
    working_dir = optional(string),
    command     = optional(string),
    environment = optional(any)
  })
  description = "The configuration for the local provisioner."
  default     = {}
}

variable "tags" {
  type        = list(string)
  description = "The tags to apply to the container."
  default     = []
}