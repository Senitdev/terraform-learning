resource "local_file" "config" {
  filename = "${path.root}/${var.service_name}.conf"
  content  = <<-EOT
    PROJECT=${var.project_name}
    ENVIRONMENT=${var.environment}
    SERVICE=${var.service_name}
    PORT=${var.ports}
  EOT
}