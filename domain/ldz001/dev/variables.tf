variable "location" {
  description = "The Azure region for the dev environment."
  type        = string
  default     = "eastus"
}

variable "tags" {
  description = "A map of tags to apply to all resources in the dev environment."
  type        = map(string)
  default = {
    environment = "dev"
    ldz         = "ldz001"
    owner       = "rafael.guedes"
    project     = "data-platform"
  }
}