output "container_id" {
  description = "The ID of the container."
  value       = proxmox_lxc.container.vmid
}

output "hostname" {
  description = "The hostname of the container."
  value       = proxmox_lxc.container.hostname
}

output "ip_address" {
  description = "The IP address of the container."
  value       = proxmox_lxc.container.network[0].ip
}
