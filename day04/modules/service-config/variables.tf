variable "project_name" {
  description = "Nom du projet"
  type        = string
}
variable "environment" {
  description = "Environnement cible"
  type        = string
}
variable "service_name" {
  description = "Nom du service"
  type        = string
}
variable "ports" {
  description = "Port du service"
  type        = number
}