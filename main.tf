# Create Docker network

resource "docker_network" "application_network" {
  name   = "${var.project_name}-network"
  driver = "bridge"
}

# Pull Nginx Docker image

resource "docker_image" "nginx" {
  name         = var.docker_image
  keep_locally = true
}

# Create Nginx container

resource "docker_container" "nginx" {
  name  = var.container_name
  image = docker_image.nginx.image_id

  restart = "unless-stopped"

  ports {
    internal = var.internal_port
    external = var.external_port
  }

  networks_advanced {
    name = docker_network.application_network.name
  }

  # Mount custom DevOps dashboard website

  mounts {
    target    = "/usr/share/nginx/html"
    source    = abspath("${path.module}/frontend")
    type      = "bind"
    read_only = true
  }

  labels {
    label = "environment"
    value = "devops-project"
  }

  labels {
    label = "managed-by"
    value = "terraform"
  }
}
