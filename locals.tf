locals {
  name_prefix = "${var.project_name}-${var.environment}"

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
  }

  web_subnets = {
    for k, s in aws_subnet.private :
    k => s.id
  }
}
