output "environment" {
  value = var.environment
}

output "generated_services" {
  value = keys(module.service_config)
}

output "configuration_files" {
  value = {
    for name, service in module.service_config :
    name => service.config_file
  }
}