output "config_file" {
  description = "Chemin de configuration"
  value       = local_file.config.filename
}
output "service_name" {
  description = "Nom du service"
  value       = var.service_name
}