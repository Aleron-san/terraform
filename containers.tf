resource "proxmox_virtual_environment_container" "ubuntu_ct" {
  description = "Ubuntu LXC created by Terraform"

  node_name = "pve"
  vm_id     = 120

  tags = ["terraform", "ubuntu", "lxc"]

  started       = true
  start_on_boot = true
  unprivileged  = false
  #unprivileged  = true




  initialization {
    hostname = "ubuntu-ct"

    ip_config {
      ipv4 {
        address = "192.168.11.120/24"
        gateway = "192.168.11.1"
      }
    }

    user_account {
      password = var.ct_root_password

      keys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINsfSftTqdj03AGYycxC5Z1zOxkwwi/gAG37IZ+hlDDf ooo.assp@gmail.com",
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOIkUuDKfCJuZPg1+iDHDtKY/IPpfqA6RQQtStCEwyNb ooo.assp@gmail.com"
      ]
    }

    dns {
      domain  = "home.local"
      servers = ["192.168.11.1", "1.1.1.1"]
    }
  }

  operating_system {
    template_file_id = "local:vztmpl/ubuntu-24.04-standard_24.04-2_amd64.tar.zst"
    type             = "ubuntu"
  }

  cpu {
    cores = 2
  }

  memory {
    dedicated = 2048
    swap      = 512
  }

  disk {
    datastore_id = "local-lvm"
    size         = 8
  }

  network_interface {
    name   = "eth0"
    bridge = "vmbr0"
  }


  features {
    nesting = true
 }

  startup {
    order      = 1
    up_delay   = 30
    down_delay = 30
  }
}
