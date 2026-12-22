terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~>2.5"
    }
  }
}
provider "local" {}
locals {
  enabled_services = {
    for name, config in var.services :
    name => config if config.enabled
  }

}
module "service_config" {
  source       = "./modules/service-config"
  for_each     = local.enabled_services
  project_name = var.project_name
  environment  = var.environment
  service_name = each.key
  ports        = each.value.port

}
resource "local_file" "summary" {
  filename = "${path.module}/summary.txt"
  content  = <<-EOT
      PROJECT = ${var.project_name}
      ENVIRONMENT= ${var.environment}
      SERVICES=${join(" ,", keys(module.service_config))}
    EOT
}