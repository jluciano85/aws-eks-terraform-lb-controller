variable "project_name" {
  type        = string
  description = "Project name for tagging resources (Name tag)"
}

variable "tags" {
  type        = map(string)
  description = "Map of tags to assign to resources"
}

variable "cluster_name" {
  type        = string
  description = "The name of the EKS cluster to create the node group mng"
}

variable "subnet_private_1a" {
  type        = string
  description = "Private subnet ID for availability zone 1a"
}

variable "subnet_private_1b" {
  type        = string
  description = "Private subnet ID for availability zone 1b"
}