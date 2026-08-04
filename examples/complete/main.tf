# Chama o módulo EKS do GitHub
module "eks" {
  source = "git@github.com:jluciano85/terraform.git?ref=master"

  # Configuração da rede e do cluster
  cidr_block   = "10.0.0.0/16" # Bloco de IPs da VPC
  project_name = "demo-eks"    # Nome base dos recursos
  region       = var.region    # Região AWS

  # Tags aplicadas em todos os recursos
  tags = local.tags
}