terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}
provider "docker" {
  host = "unix:///var/run/docker.sock"
}
resource "docker_image" "nginx" {
  name = "nginx:latest"
}
resource "docker_container" "nginx" {
  name  = "terraform-nginx"
  image = docker_image.nginx.image_id
  networks_advanced {
    name = docker_network.platform_network.name
  }
  ports {
    internal = 80
    external = 8090
  }
}
resource "docker_network" "platform_network" {
  name = "platform-network"
}
resource "docker_volume" "postgres_data" {
  name = "platform-postgres-data"
}
resource "docker_image" "postgres" {
  name = "postgres:16"
}

resource "docker_container" "postgres" {
  name  = "platform-postgres"
  image = docker_image.postgres.image_id
  networks_advanced {
    name = docker_network.platform_network.name
  }
  env = [
    "POSTGRES_USER=platform",
    "POSTGRES_PASSWORD=local_dev_password",
    "POSTGRES_DB=platform_db"
  ]
  volumes {
    volume_name    = docker_volume.postgres_data.name
    container_path = "/var/lib/postgresql/data"
  }
  ports {
    internal = 5432
    external = 5433
  }
}
resource "docker_image" "redis" {
  name = "redis:7-alpine"
}
resource "docker_image" "rag_frontend" {
  name = var.frontend_image
}
resource "docker_container" "rag-fontend" {
  name  = var.container_name
  image = docker_image.rag_frontend.image_id
  networks_advanced {
    name = docker_network.platform_network.name
  }
  ports {
    internal = var.internal_port
    external = var.external_port
  }
}
resource "docker_container" "redis" {
  name  = "platform-redis"
  image = docker_image.redis.image_id
  networks_advanced {
    name = docker_network.platform_network.name
  }
  ports {
    internal = 6379
    external = 6380
  }
}