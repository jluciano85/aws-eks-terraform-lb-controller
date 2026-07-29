output "cluster_name" {
  value = aws_eks_cluster.eks_cluster.name
}

output "oidc" {
  value = aws_eks_cluster.eks_cluster.identity[0].oidc[0].issuer
}

# 1. URL do OIDC
output "oidc_provider_url" {
  value = aws_eks_cluster.eks_cluster.identity[0].oidc[0].issuer
}

# 2. ARN do OIDC Provider usando o nome correto do seu recurso (eks_oidc)
output "oidc_provider_arn" {
  value = aws_iam_openid_connect_provider.eks_oidc.arn
}

# 3. ID do OIDC extraído da URL (o split pega a última parte após a barra "/")
output "oidc_provider_id" {
  value = element(split("/", aws_eks_cluster.eks_cluster.identity[0].oidc[0].issuer), length(split("/", aws_eks_cluster.eks_cluster.identity[0].oidc[0].issuer)) - 1)
}

output "certificate_authority" {
  value = aws_eks_cluster.eks_cluster.certificate_authority[0].data
}

output "endpoint" {
  value = aws_eks_cluster.eks_cluster.endpoint
}