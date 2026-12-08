variable "aws_region" {
  description = "AWS region for infrastructure deployment"
  type        = string
  default     = "us-east-2"
}

variable "db_password" {
  description = "RDS database password"
  type        = string
  sensitive   = true
}
