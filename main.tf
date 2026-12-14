terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.2"
    }
  }
}

provider "docker" {}

resource "docker_image" "nginx_image" {
  name         = "nginx:alpine"
  keep_locally = false
}

resource "docker_container" "web_container" {
  image = docker_image.nginx_image.image_id
  name  = "terraform-nginx-demo"

  ports {
    internal = 80
    external = 8085
  }
}
