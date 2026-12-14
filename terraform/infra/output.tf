output "github_tf_plan_role_arn" {
  description = "IAM Role ARN assumed by GitHub Actions on Pull Requests"
  value       = aws_iam_role.github_tf_plan.arn
}

output "github_deploy_role_arn" {
  description = "IAM Role ARN assumed by GitHub Actions on main branch merges"
  value       = aws_iam_role.github_deploy.arn
}
