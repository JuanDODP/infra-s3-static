variable "aws_region" {
  description = "Región de AWS donde se creará el bucket"
  type        = string
  default     = "us-east-2"
}

variable "domain_name" {
  description = "Nombre del dominio en DuckDNS que asociamos al proyecto"
  type        = string
}

variable "environment" {
  description = "Entorno de despliegue"
  type        = string
  default     = "dev"
}