output "container_information" {
  value = [for i in docker_container.to-do-container : join("->", [i.name, i.network_data[0].ip_address, i.ports[0].external])]
}
