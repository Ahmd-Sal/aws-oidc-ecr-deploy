resource "aws_secretsmanager_secret" "app" {
  name                    = "${var.project_name}/prod/app"
  description             = "Application secrets for ${var.project_name}"
  recovery_window_in_days = 0 # allows immediate delete on terraform destroy. the value should be 14+ in real prod.
}

resource "aws_secretsmanager_secret" "migrator" {
  name                    = "${var.project_name}/prod/db-migrator"
  description             = "Migrator secrets for ${var.project_name}"
  recovery_window_in_days = 0
}
