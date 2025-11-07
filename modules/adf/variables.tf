variable "adf_name" {
  description = "The name for the Azure Data Factory."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group."
  type        = string
}

variable "location" {
  description = "The Azure region."
  type        = string
}

variable "tags" {
  description = "A map of tags."
  type        = map(string)
}