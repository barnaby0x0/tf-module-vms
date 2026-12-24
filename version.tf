terraform {
  required_providers {
    proxmox = {
      source = "bpg/proxmox"
      # version = ">= 0.96, < 0.100"
      version = ">= 0.113.0, < 0.135.0"
    }
  }
}