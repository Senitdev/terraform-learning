output "config_file" {
  value = local_file.config.filename
}

output "service_name" {
  value = var.service_name
}