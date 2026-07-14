terraform {
  required_version = ">= 1.0.0" # Garante que roda na sua VM moderna v1.13.0

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "4.48.0" # <--- Força o download exato da versão do professor
    }
  }
}

provider "aws" {
  region = "us-east-1" # ou a região que estiver usando no curso
}