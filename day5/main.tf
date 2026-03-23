variable "container_config" {
  default = [
    { name = "web1", port = 8081 },
    { name = "web2", port = 8082 },
    { name = "web3", port = 8083 }
  ]
}

resource "docker_container" "multi" {
  for_each = { for c in var.container_config : c.name => c }

  name  = each.value.name
  image = "nginx:latest"

  ports {
    internal = 80
    external = each.value.port
  }
}

output "urls" {
  value = [for c in var.container_config : "http://localhost:${c.port}"]
}
