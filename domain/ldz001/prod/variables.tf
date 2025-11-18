variable "location" {
  description = "The Azure region for the prod environment."
  type        = string
  default     = "eastus"
}

variable "tags" {
  description = "A map of tags to apply to all resources in the prod environment."
  type        = map(string)
  default = {
    environment = "prod"
    ldz         = "ldz001"
    owner       = "rafael.guedes"
    project     = "data-platform"
  }
}