variable "cidr_block" {
  type        = string
  description = "Networking CIDR block for the VPC"

}

variable "project_name" {
  type        = string
  description = "Project name for tagging resources (Name tag)"
}

variable "region" {
  type        = string
  description = "AWS region to deploy resources"
}

variable "tags" {
  type        = map(string)
  description = "Tags for the resources"
}