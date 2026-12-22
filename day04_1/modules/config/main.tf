resource "local_file" "config" {
    filename="${path.root}/${var.service_name}.conf"
    content =<<-EOT 
     PROJECT =${var.project_name}
     ENVIRONNEMENT=${var.project_name}
     SERVICE=${var.service_name}
     PORT=${var.ports}
  EOT
}