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
resource "local_file" "service_config" {
  for_each = local.enabled_services
  filename = "${path.module}/${each.key}.conf"
  content  = <<-EOT
    PROJECT=${var.project_name}
    ENVIRONMENT=${var.environment}
    SERVICE=${each.key}
    PORT=${each.value.port}
  EOT
}
resource "local_file" "summary" {
  filename   = "${path.module}/summary.txt"
  content    = <<-EOT
        PROJECT=${var.project_name}
        ENVIRONNEMENT=${var.environment}
        ENABLED SERVICE=${join(", ", keys(local.enabled_services))}
    EOT
  depends_on = [local_file.service_config]
}