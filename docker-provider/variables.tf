#Variables 
variable "container_count" {
  description = "Number of containers to create"
  type        = number
  default     = 2
}

#Container Image
variable "container_image" {
  description = "Docker image for the container"
  type        = map
  default     = {
    prod = "thihathura/to-do-app:latest"
    stg  = "ytechnologies/to-do-app"
  }
}


#Internal Port
variable "internal_port" {
  description = "Internal port for the container"
  type        = number

  validation {
    condition = var.internal_port == 3000 
    error_message = "Internal port must be 3000"
  }
}
variable "external_port" {
  description = "External port for the container"
  type        = number

  validation {
    condition = var.external_port >= 3000 &&  var.external_port <= 3010
    error_message = "External port must be greater than or equal to 300 and less than or equal to 3010"
  }
}

#Stg Ports
variable "stg_internal_port" {
  description = "Internal port for the container"
  type        = number

  validation {
    condition = var.stg_internal_port == 3000
    error_message = "Internal port must be 3000"
  }
}
variable "stg_external_port" {
  description = "External port for the container"
  type        = number

  validation {
    condition = var.stg_external_port >= 8000 &&  var.stg_external_port <= 8010
    error_message = "External port must be greater than or equal to 8000 and less than or equal to 3010"
  }
}