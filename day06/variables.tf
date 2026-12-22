variable "container_name" {
  description = "Nom du conteneur"
  type        = string
  default     = "rag-frontend"
}
variable "internal_port" {
  description = "Port interne du conteneur"
  type        = number
  default     = 3000
}
variable "external_port" {
  description = "Port externe du conteneur"
  type        = number
  default     = 3000
}
variable "frontend_image" {
  description = "Image Docker du frontend"
  type        = string
  default     = "devgalsen/rag-frontend:v1.0.0"
}