terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0" # Note: Adjusted version based on provider availability
    }
  }
}

provider "docker" {
  host = "npipe:////.//pipe//docker_engine"
}

resource "docker_image" "nginx" {
  name         = "nginx:latest"
  keep_locally = false
}

resource "docker_container" "webserver" {
  name  = "terraform-webserver"
  image = docker_image.nginx.image_id
  ports {
    internal = 80
    external = 8084
  }
}