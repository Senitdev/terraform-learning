output "project_name" {
  description = "Nom complet du projet"
  value       = local.full_project_name
}
output "configuration_file" {
  description = "Chemin du fichier généré"
  value       = local_file.application_config.filename
}
output "services" {
  description = "Liste des services"
  value       = var.services
}
output "replicas" {
  description = "Nombre de replicas"
  value       = var.replicas
}