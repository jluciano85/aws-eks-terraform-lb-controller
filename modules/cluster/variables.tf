variable "project_name" {
  type        = string
  description = "Project name for tagging resources (Name tag)"
}

variable "tags" {
  type        = map(string)
  description = "Map of tags to assign to resources"
}

variable "public_subnet_1a" {
  type        = string
  description = "Public subnet ID for availability zone 1a"
}

variable "public_subnet_1b" {
  type        = string
  description = "Public subnet ID for availability zone 1b"
}
