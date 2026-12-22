terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~>2.5"
    }
  }
}
provider "local" {}
resource "local_file" "hello" {
  filename = "${path.module}/hello.txt"
  content  = <<-EOT
    Bonjour Terraform !
    Je commence ma formation infrastructure as Code.
    Mon premier projet Terraform fonctionne.Je tests les mise a jour si un
    changement est detecté
    EOT

}