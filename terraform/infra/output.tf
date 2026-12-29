#OIDC outputs

output "github_tf_plan_role_arn" {
  description = "IAM Role ARN assumed by GitHub Actions on Pull Requests"
  value       = aws_iam_role.github_tf_plan.arn
}

output "github_deploy_role_arn" {
  description = "IAM Role ARN assumed by GitHub Actions on main branch merges"
  value       = aws_iam_role.github_deploy.arn
}

# Application Load Balancer Outputs

output "alb_dns_name" {
  description = "Public DNS name of the Application Load Balancer"
  value       = aws_lb.main.dns_name
}

output "alb_http_url" {
  description = "HTTP base URL for initial lab smoke testing"
  value       = "http://${aws_lb.main.dns_name}"
}

# RDS outputs

output "rds_endpoint" {
  description = "RDS PostgreSQL hostname"
  value       = aws_db_instance.postgres.address
}

output "rds_port" {
  description = "RDS PostgreSQL port"
  value       = aws_db_instance.postgres.port
}

output "rds_master_secret_arn" {
  description = "Secrets Manager ARN holding the RDS master credentials"
  value       = aws_db_instance.postgres.master_user_secret[0].secret_arn
}
