provider "proxmox" {
  endpoint  = "https://192.168.11.100:8006/"
  api_token = var.proxmox_api_token
  insecure  = true
}
