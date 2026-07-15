terraform {
  required_version = ">= 1.0.0" # Garante que roda na sua VM moderna v1.13.0

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "4.48.0" # <--- Força o download exato da versão do professor
    }
  }
  backend "s3" {
    bucket = "terraform-982088626978-us-east-1-an"
    key    = "dev/terraform.tfstate"
    region = "us-east-1"
  }
}


provider "aws" {
  region = "us-east-1" # ou a região que estiver usando no curso
}