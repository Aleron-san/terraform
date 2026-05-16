output "proxmox_nodes" {
  value = data.proxmox_virtual_environment_nodes.available.names
}

output "node_cpu" {
  value = data.proxmox_virtual_environment_node.pve.cpu_count
}

output "node_memory" {
  value = data.proxmox_virtual_environment_node.pve.memory_total
}
