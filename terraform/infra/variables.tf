variable "aws_region" {
  description = "AWS region for infrastructure deployment"
  type        = string
}

variable "project_name" {
  description = "Project prefix used for resource naming"
  type        = string
  default     = "aws-oidc-ecr-deploy"
}

variable "tf_state_bucket" {
  description = "Name of the S3 bucket storing Terraform remote state"
  type        = string
}

variable "github_repo_sub_prefix" {
  description = "GitHub OIDC subject prefix (e.g., repo:owner/repo or repo:owner@id/repo@id)"
  type        = string
}
