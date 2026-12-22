variable "project_name" {
  type    = string
  default = "rag-platform"
}
variable "environment" {
  type    = string
  default = "Developpement"
}
variable "services" {
  type = map(object({
    port    = number
    enabled = bool
  }))
  default = {
    backend = {
      port    = 8080
      enabled = true
    }
    frontend = {
      port    = 3000
      enabled = true
    }
    postgres = {
      port    = 5432
      enabled = true
    }
    redis = {
      port    = 6379
      enabled = true
    }
    ollama = {
      port    = 11434
      enabled = false
    }
  }
}