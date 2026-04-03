variable "db_password" {
  description = "Database password"
  type        = string
  default     = "SuperSecret123!"  # hardcoded default
  sensitive   = false              # should be true
}

variable "jwt_secret" {
  description = "JWT signing secret"
  type        = string
  default     = "production-jwt-secret-key-abc"
  sensitive   = false
}

variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}
