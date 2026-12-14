variable "namespace" {
  type    = string
  default = "tf-lab"
}

variable "image" {
  type    = string
  default = "nginx:latest"
}

variable "replicas" {
  type    = number
  default = 2
}

variable "container_port" {
  type        = number
  description = "Porta onde a app escuta dentro do contentor"
  default     = 80
}