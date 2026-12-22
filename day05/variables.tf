variable "project_name" {
  type = string
}

variable "environment" {
  type = string

  validation {
    condition = contains(
      ["development", "staging", "production"],
      var.environment
    )
    error_message = "Environnement invalide."
  }
}

variable "services" {
  type = map(object({
    port     = number
    replicas = number
    enabled  = bool
  }))
}