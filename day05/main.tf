terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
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
  source   = "./modules/service-config"
  for_each = local.enabled_services

  project_name = var.project_name
  environment  = var.environment
  service_name = each.key
  port         = each.value.port
  replicas     = each.value.replicas
}