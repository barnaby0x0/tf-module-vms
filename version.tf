terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
    #   version = "~> 0.96"
      version = ">= 0.96, < 1.0"
    }
  }
}