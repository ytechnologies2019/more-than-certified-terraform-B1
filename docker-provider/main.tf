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

resource "docker_image" "to-do-app" {
  name = "thihathura/to-do-app:latest"
}

# Create a container
resource "docker_container" "to-do-container" {
  image = docker_image.to-do-app.image_id
  name  = "to-do-app"
  ports {
    internal = 3000
    external = 3000
  }
}