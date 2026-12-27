
locals {
  container_image = terraform.workspace == "prod" ? var.container_image.prod : var.container_image.stg
  container_ports = terraform.workspace == "prod" ? var.external_port : var.stg_external_port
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
  name = local.container_image
}

# Create a container
resource "docker_container" "to-do-container" {
  count = var.container_count
  image = docker_image.to-do-app.image_id
  name  = join("-", ["to-do-app", random_string.random_name[count.index].id, terraform.workspace])
  ports {
    internal = var.internal_port
    external = local.container_ports + count.index
  }

  volumes {
    volume_name  = "todos-vol" 
    container_path = "/etc/todos"
  }
}
