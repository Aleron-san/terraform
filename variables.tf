variable "proxmox_api_token" {
  type      = string
  sensitive = true
}

variable "ct_root_password" {
  type      = string
  sensitive = true
}


variable "ct_ssh_keys" {
  description = "SSH public keys for LXC containers"
  type        = list(string)
}
