output "generated_services" {
  value = keys(local.enabled_services)
}
output "generated_files" {
  value = {
    for name, file in local_file.service_config :
    name => file.filename
  }
}
output "summary_file" {
  value = local_file.summary.filename
}