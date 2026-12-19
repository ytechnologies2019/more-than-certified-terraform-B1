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

#Random String1 (xylp)
resource "random_string" "random_name" {
    length   = 4
    special  = false 
    lower    = true 
    upper    = false
}

#Random String1 (xylp)
resource "random_string" "random_name2" {
    length   = 4
    special  = false 
    lower    = true 
    upper    = false
}

#Image Pull
resource "docker_image" "to-do-app" {
  name = "thihathura/to-do-app:latest"
}

# Create a container
resource "docker_container" "to-do-container" {
  image = docker_image.to-do-app.image_id
  name  = join("-", ["to-do-app" , random_string.random_name.id])
  ports {
    internal = 3000
    #external = 3000
  }
}

resource "docker_container" "to-do-container2" {
  image = docker_image.to-do-app.image_id
  name  = join("-", ["to-do-app" , random_string.random_name2.id])
  ports {
    internal = 3000
    #external = 3000
  }
}

output "container_information" {
  value = join (" ", [docker_container.to-do-container.name , join(":" , [docker_container.to-do-container.network_data[0].ip_address , docker_container.to-do-container.ports[0].external])])
}

