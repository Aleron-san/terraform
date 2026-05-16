data "proxmox_virtual_environment_nodes" "available" {}

data "proxmox_virtual_environment_node" "pve" {
  node_name = "pve"
}
