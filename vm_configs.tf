locals {
  vm_configs = flatten([
    for content in var.vm_definitions : [
      yamldecode(
        base64decode(content)
      )
    ]
  ])
}

module "config" {
  source     = "git::https://gitlab.com/devops-0x0/tf-module-definitions.git?ref=1.0.0"
  vm_configs = local.vm_configs
}

locals {
  configs = module.config.vm_configs
}

output "name" {
  value = local.configs
}
