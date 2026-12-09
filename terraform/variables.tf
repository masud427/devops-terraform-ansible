variable "aws_region" {
  description = "AWS region for the S3 website"
  type        = string
  default     = "eu-central-1"
}

variable "bucket_name" {
  description = "Globally unique S3 bucket name"
  type        = string
  default     = "masud-devops-portfolio-site-2026"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "production"
}
