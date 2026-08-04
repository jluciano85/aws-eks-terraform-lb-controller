# Definição das tags padrão aplicadas aos recursos da AWS
locals {
  tags = {
    Department   = "DevOps"
    Organization = "Infrastructure and Operations"
    Project      = "EKS"
    Environment  = "Development"
  }
}