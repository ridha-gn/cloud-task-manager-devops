variable "location" {
  description = "The Azure region where resources will be created"
  type        = string
  default     = "East US"
}

variable "environment" {
  description = "The deployment environment (dev, staging, prod)"
  type        = string
  default     = "dev"
}

variable "postgres_admin_password" {
  description = "Password for PostgreSQL administrator"
  type        = string
  sensitive   = true
  default     = "ChangeThisInProduction!"
}
