# =============================================================================
# CONFIGURAÇÃO DO TERRAFORM E PROVEDORES
# =============================================================================

terraform {
  # Versão mínima do Terraform exigida
  required_version = ">= 1.0.0"

  # Onde o estado do Terraform será salvo (Backend S3)
  backend "s3" {
    bucket = "seu-bucket-s3"             # Substitua pelo SEU bucket
    key    = "caminho/terraform.tfstate" # Caminho do arquivo de estado
    region = "us-east-1"                 # Região do bucket
  }

  # Provedores necessários e suas versões
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.23"
    }
    helm = {
      source  = "hashicorp/helm"
      version = "~> 2.12"
    }
  }
}

# Configuração do provedor AWS
provider "aws" {
  region = "us-east-1" # Região onde os recursos serão criados
}

# Configuração do provedor Kubernetes
# Usa o arquivo .kube/config gerado pelo comando:
# aws eks update-kubeconfig --region us-east-1 --name demo-eks-cluster
provider "kubernetes" {
  config_path = "~/.kube/config"
}

# Configuração do provedor Helm
# Herda a mesma configuração do provedor Kubernetes
provider "helm" {
  kubernetes {
    config_path = "~/.kube/config"
  }
}