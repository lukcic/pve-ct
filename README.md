# Proxmox LXC Terraform Module

This Terraform module creates and configures a Proxmox LXC container. It is designed to be a reusable module that can be used to quickly provision new containers with a variety of customizable settings.

## Features

*   Create a new LXC container on a Proxmox VE host.
*   Customize the container's hardware resources (cores, memory, swap).
*   Configure the container's network interfaces (static or DHCP).
*   Add mount points to the container.
*   Run provisioners to configure the container after it is created.
*   Supports both remote and local provisioners.

## Usage

Here is an example of how to use this module to create a new LXC container:

```hcl
module "lxc" {
  source = "./"

  hostname           = "my-container"
  container_id       = 101
  target_node        = "pve1"
  container_password = "my-secret-password"
  ssh_public_keys    = "/path/to/my/public_key.pub"
  ssh_conn_private_key = "/path/to/my/private_key"

  network = [{
    name   = "eth0"
    bridge = "vmbr0"
    ip     = "192.168.1.100"
    gw     = "192.168.1.1"
    dns    = "1.1.1.1"
  }]
}
```

## Prerequisites

*   Terraform v1.5.5 or later must be installed.
*   Access to a Proxmox VE host.
*   A Proxmox API token with sufficient permissions.

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| `hostname` | The container's hostname. | `string` | n/a | yes |
| `hardware` | Defines the container's hardware resources. | `object({ cores = optional(number, 2), memory = optional(number, 1024), swap = optional(number, 1024) })` | `{}` | no |
| `target_node` | The Proxmox node to deploy the container to. | `string` | n/a | yes |
| `ostemplate` | The Proxmox template to use for the container. | `string` | `"local:vztmpl/ubuntu-22.04-standard_22.04-1_amd64.tar.zst"` | no |
| `container_password` | The password for the root user of the container. | `string` | n/a | yes |
| `container_id` | The unique ID of the container. | `number` | n/a | yes |
| `searchdomain` | The search domain for the container. | `string` | `"lukcic.net"` | no |
| `network` | The network configuration for the container. | `list(object({ name = optional(string, "eth0"), bridge = optional(string, "vmbr254"), ip = optional(string, "dhcp"), gw = optional(string), tag = optional(string), dns = optional(string) }))` | `[]` | yes |
| `mountpoint` | The mount point configuration for the container. | `list(object({ storage = string, volume = string, mp = string, size = string }))` | `[]` | no |
| `settings` | The settings for the container. | `object({ onboot = optional(bool, true), unprivileged = optional(bool, true), start = optional(bool, true), protection = optional(bool, true), nesting = optional(bool, true), mount = optional(string, "") })` | `{}` | no |
| `ssh_public_keys` | The path to the SSH public keys file. | `string` | n/a | yes |
| `rootfs` | The root filesystem configuration for the container. | `object({ storage = string, size = string })` | `{ storage = "local-zfs", size = "10G" }` | no |
| `ssh_conn_private_key` | The path to the SSH private key file for the provisioner connection. | `string` | n/a | yes |
| `remote_provisioner_commands` | The list of commands to be executed by the remote provisioner. | `list(string)` | `[]` | no |
| `local_provisioner` | The configuration for the local provisioner. | `object({ working_dir = optional(string), command = optional(string), environment = optional(any) })` | `{}` | no |
| `tags` | The tags to apply to the container. | `list(string)` | `[]` | no |

## Outputs

| Name | Description |
|------|-------------|
| `container_id` | The ID of the container. |
| `hostname` | The hostname of the container. |
| `ip_address` | The IP address of the container. |

## Author

This module is maintained by [Your Name].
