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
  full_project_name = "${var.project_name}-${var.environnement}"
  services_list     = join(" ", var.services)
  configuration     = <<-EOT
PROJECT:${local.full_project_name}
ENVIRONNEMENT :${var.environnement}
REPLICAS:${var.replicas}
SERVICES: 
${local.services_list}
PORTS:
${jsonencode(var.ports)}
EOT
}
resource "local_file" "application_config" {
  filename = "${path.module}/${local.full_project_name}.txt"
  content  = local.configuration
}