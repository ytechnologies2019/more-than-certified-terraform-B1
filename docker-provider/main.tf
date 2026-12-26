terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "4.7.0"
    }
  }
}

provider "docker" {
  host = "unix:///var/run/docker.sock"
}

#Random String
resource "random_string" "random_name" {
  count   = var.container_count
  length  = 4
  special = false
  upper   = false
}

#Image Pull
resource "docker_image" "to-do-app" {
  name = "thihathura/to-do-app:latest"
}

# Create a container
resource "docker_container" "to-do-container" {
  count = var.container_count
  image = docker_image.to-do-app.image_id
  name  = join("-", ["to-do-app", random_string.random_name[count.index].id])
  ports {
    internal = var.internal_port
    external = var.external_port + count.index
  }

  volumes {
    volume_name  = "todos-vol" 
    container_path = "/etc/todos"
  }
}

output "container_information" {
  value = [for i in docker_container.to-do-container : join("->", [i.name, i.network_data[0].ip_address, i.ports[0].external])]
}

