output "config_file" {
    description="Chemin de configuration"
    value=local_file.config.filename
}
output "service_name" {
    description ="Definit le service"
    value= var.service_name
}