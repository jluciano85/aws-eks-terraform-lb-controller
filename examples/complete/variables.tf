# Define a região AWS onde a infraestrutura será criada
variable "region" {
  description = "Região AWS para provisionar os recursos"
  type        = string
  default     = "us-east-1"
}