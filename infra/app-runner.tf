# Resource group for dynamic querying via tag
resource "aws_resourcegroups_group" "checklist" {
  name        = var.resource_group_name
  description = "Resource group for Checklist application resources"
  resource_query {
    query = jsonencode({
      ResourceTypeFilters = ["AWS::AllSupported"]
      TagFilters = [
        { Key = "Environment", Values = [local.common_tags["Environment"]] },
        { Key = "Owner", Values = [local.common_tags["Owner"]] },
        { Key = "CostCenter", Values = [local.common_tags["CostCenter"]] }
      ]
    })
    type = "TAG_FILTERS_1_0"
  }
  tags = aws_servicecatalogappregistry_application.app.application_tag
}

resource "aws_ecr_repository" "checklist" {
    name = var.ecr_repository_name
}
 

# ECR repository is created externally via AWS CLI in the CI workflow.
# Ensure repository named var.ecr_repository_name exists before apply.
data "aws_ecr_repository" "this" {
  name = var.ecr_repository_name
}

# ---------------------------
# IAM Role for App Runner
# ---------------------------
data "aws_iam_policy_document" "apprunner_trust" {
  statement {
    actions = ["sts:AssumeRole"]
    principals {
      type        = "Service"
      identifiers = ["build.apprunner.amazonaws.com", "tasks.apprunner.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "apprunner_ecr_access" {
  name               = "${var.service_name}-ecr-access"
  assume_role_policy = data.aws_iam_policy_document.apprunner_trust.json
  tags               = aws_servicecatalogappregistry_application.app.application_tag
}

resource "aws_iam_role_policy_attachment" "apprunner_ecr_access" {
  role       = aws_iam_role.apprunner_ecr_access.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSAppRunnerServicePolicyForECRAccess"
}

# ---------------------------
# Auto Scaling Configuration
# ---------------------------
resource "aws_apprunner_auto_scaling_configuration_version" "basic" {
  auto_scaling_configuration_name = "${var.service_name}-asc"
  max_concurrency                 = 80
  min_size                        = 1
  max_size                        = 5
  tags                            = aws_servicecatalogappregistry_application.app.application_tag
}

# ---------------------------
# App Runner Service
# ---------------------------
data "aws_caller_identity" "me" {}
data "aws_region" "cur" {}

locals {
  image = "${data.aws_caller_identity.me.account_id}.dkr.ecr.${data.aws_region.cur.id}.amazonaws.com/${var.ecr_repository_name}:${var.image_tag}"
}

resource "aws_apprunner_service" "api" {
  service_name                   = var.service_name
  auto_scaling_configuration_arn = aws_apprunner_auto_scaling_configuration_version.basic.arn
  source_configuration {
    image_repository {
      image_repository_type = "ECR"
      image_identifier      = local.image
      image_configuration { 
        port = "8080" 
        runtime_environment_variables = {
          "MYSQL_URL" : "${var.db_url}",
          "MYSQL_USER" : "${var.db_user}",
          "MYSQL_PASSWORD" : "${var.db_password}"   
        }
        }
    }
    authentication_configuration { access_role_arn = aws_iam_role.apprunner_ecr_access.arn }
    auto_deployments_enabled = true
  }
  instance_configuration {
    cpu    = "1024"
    memory = "2048"
  }
/*  health_check_configuration {
    protocol            = "HTTP"
    path                = "/health-check"
    interval            = 10
    timeout             = 5
    healthy_threshold   = 1
    unhealthy_threshold = 3
  }*/
  network_configuration {
    egress_configuration {
      egress_type       = "VPC"
      vpc_connector_arn = var.apprunner_vpc_connector_arn
    }
  }
  tags = aws_servicecatalogappregistry_application.app.application_tag
}