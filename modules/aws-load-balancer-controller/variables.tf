variable "project_name" {
  type = string
}

variable "tags" {
  type = map(string)
}

variable "oidc" {
  type        = string
  description = "URL do OIDC do EKS Cluster"
}

variable "cluster_endpoint" {
  type        = string
  description = "Endpoint do cluster EKS"
}

variable "cluster_ca_cert" {
  type        = string
  description = "Certificado CA do cluster EKS"
}

variable "cluster_name" {
  type        = string
  description = "Nome do cluster EKS"
}

variable "vpc_id" {
  type        = string
  description = "ID da VPC do EKS Cluster"
}