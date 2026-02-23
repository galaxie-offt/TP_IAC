#terraform {
#  required_providers {
#    proxmox = {
#      source  = "telmate/proxmox"
#      version = "= 3.0.2-rc03"
#    }
#  }
#}

#provider "proxmox" {
#  pm_api_url      = "https://10.5.250.1:8006/api2/json"
#  pm_user         = "terraform@pve"
#  pm_password     = "$clone89"
#  pm_tls_insecure = true
#}

terraform {
  required_providers {
    proxmox = {
      source  = "telmate/proxmox"
      version = "= 3.0.2-rc03"
    }
  }
}

provider "proxmox" {
  pm_api_url          = "https://10.5.250.1:8006/api2/json"
  pm_user             = "terraform@pve"
  pm_password         = "$clone89"
  pm_tls_insecure     = true
  pm_minimum_permission_check = false  # Désactive VM.Monitor check
}
