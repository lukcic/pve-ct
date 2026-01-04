resource "proxmox_lxc" "container" {
  hostname     = var.hostname
  cores        = var.hardware.cores
  memory       = var.hardware.memory
  swap         = var.hardware.swap
  target_node  = var.target_node
  ostemplate   = var.ostemplate
  password     = var.container_password
  vmid         = var.container_id
  onboot       = var.settings.onboot
  unprivileged = var.settings.unprivileged
  start        = var.settings.start
  protection   = var.settings.protection
  tags         = join(",", var.tags)

  ssh_public_keys = file(var.ssh_public_keys)

  rootfs {
    storage = var.rootfs.storage
    size    = var.rootfs.size
  }

  nameserver   = one(var.network[*].dns)
  searchdomain = var.network[0].dns != null ? var.searchdomain : null

  dynamic "network" {
    for_each = var.network
    content {
      name   = network.value.name
      bridge = network.value.bridge
      ip     = network.value.ip == "dhcp" ? "dhcp" : format("%s/24", network.value.ip)
      gw     = network.value.gw
      tag    = network.value.tag
    }
  }

  dynamic "mountpoint" {
    for_each = var.mountpoint
    content {
      key     = mountpoint.key
      slot    = mountpoint.key
      storage = mountpoint.value.storage
      volume  = mountpoint.value.volume
      mp      = mountpoint.value.mp
      size    = mountpoint.value.size
    }
  }

  features {
    nesting = var.settings.nesting
    mount   = var.settings.mount
  }

  connection {
    host        = one(var.network[*].ip)
    user        = "root"
    private_key = var.ssh_conn_private_key
    agent       = false
    timeout     = "5m"
  }

  provisioner "remote-exec" {
    when   = length(var.remote_provisioner_commands) > 0
    inline = var.remote_provisioner_commands
  }

  provisioner "local-exec" {
    when        = var.local_provisioner.command != null
    working_dir = var.local_provisioner.working_dir
    command     = var.local_provisioner.command
    environment = var.local_provisioner.environment
  }

  lifecycle {
    precondition {
      condition     = var.container_id >= 100
      error_message = "The container ID must be greater than or equal to 100."
    }
  }
}