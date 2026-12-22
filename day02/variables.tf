variable "project_name" {
  description = "Nom du projet"
  type        = string
  default     = "rag-platform"
}
variable "environnement" {
  description = "Environnement de deploiement"
  type        = string
  validation {
    condition = contains(
      [
        "developpement",
        "staging",
        "production"
      ],
      var.environnement
    )
    error_message = "Environnement Invalid."
  }
}
variable "replicas" {
  description = "Nombre de replicas souhaités"
  type        = number
  default     = 2
  validation {
    condition     = var.replicas >= 1 && var.replicas <= 10
    error_message = "Le nombre de replicas doit etre compris entre 1 et 10."
  }
}
variable "services" {
  description = "Liste des services de l'application"
  type        = list(string)
  default = [
    "backend",
    "frontend",
    "postgres"
  ]
}
variable "ports" {
  description = "Ports des services"
  type        = map(number)
  default = {
    backend  = 8080
    frontend = 3000
    postgres = 5432
  }
}