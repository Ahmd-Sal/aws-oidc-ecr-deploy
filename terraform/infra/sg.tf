locals {
  security_groups = {
    alb = {
      description = "Security group for Application Load Balancer"
    }
    ecs = {
      description = "Security group for ECS tasks"
    }
    rds = {
      description = "Security group for RDS database"
    }
  }
}
resource "aws_security_group" "sg" {
  for_each    = local.security_groups
  description = each.value.description

  name   = "${var.project_name}-${each.key}-sg"
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "${var.project_name}-${each.key}-sg"
  }
}

resource "aws_vpc_security_group_ingress_rule" "alb_http" {
  security_group_id = aws_security_group.sg["alb"].id
  cidr_ipv4         = aws_vpc.main.cidr_block
  from_port         = 80
  to_port           = 80
  ip_protocol       = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "alb_to_ecs" {
  security_group_id            = aws_security_group.sg["alb"].id
  referenced_security_group_id = aws_security_group.sg["ecs"].id
  from_port                    = var.app_port
  to_port                      = var.app_port
  ip_protocol                  = "tcp"
}

resource "aws_vpc_security_group_ingress_rule" "ecs_from_alb" {
  security_group_id            = aws_security_group.sg["ecs"].id
  referenced_security_group_id = aws_security_group.sg["alb"].id
  from_port                    = var.app_port
  to_port                      = var.app_port
  ip_protocol                  = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "ecs_egress_all" {
  security_group_id = aws_security_group.sg["ecs"].id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

resource "aws_vpc_security_group_ingress_rule" "rds_from_ecs" {
  security_group_id            = aws_security_group.sg["rds"].id
  referenced_security_group_id = aws_security_group.sg["ecs"].id
  from_port                    = var.db_port
  to_port                      = var.db_port
  ip_protocol                  = "tcp"
}
