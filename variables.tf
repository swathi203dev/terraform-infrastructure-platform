variable "project_name" {
  description = "Name of the infrastructure project"
  type        = string
  default     = "swathi-terraform"
}

variable "container_name" {
  description = "Name of the Nginx container"
  type        = string
  default     = "swathi-terraform-nginx"
}

variable "docker_image" {
  description = "Docker image used for deployment"
  type        = string
  default     = "nginx:1.27-alpine"
}

variable "external_port" {
  description = "Port exposed on the host"
  type        = number
  default     = 8085
}

variable "internal_port" {
  description = "Port exposed inside the container"
  type        = number
  default     = 80
}
