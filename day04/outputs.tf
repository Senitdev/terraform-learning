output "services_configuration" {
  description = "Configurations generees par les modules"
  value = {
    for name, service in module.service_config :
    name => service.config_file
  }
}
output "summary_file" {
  value = local_file.summary.filename
}