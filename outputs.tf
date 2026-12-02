output "project_name" {
  description = "Infrastructure project name"
  value       = var.project_name
}

output "container_id" {
  description = "Created Docker container ID"
  value       = docker_container.nginx.id
}

output "container_name" {
  description = "Created Docker container name"
  value       = docker_container.nginx.name
}

output "docker_network" {
  description = "Created Docker network"
  value       = docker_network.application_network.name
}

output "application_url" {
  description = "Application access URL"
  value       = "http://localhost:${var.external_port}"
}
