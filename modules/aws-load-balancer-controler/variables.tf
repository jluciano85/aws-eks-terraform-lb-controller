variable "project_name" {
  type        = string
  description = "Project name for tagging resources (Name tag)"
}

variable "tags" {
  type        = map(string)
  description = "Map of tags to assign to resources"
}