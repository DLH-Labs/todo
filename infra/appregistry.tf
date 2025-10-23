# AppRegistry application and related resources
resource "aws_servicecatalogappregistry_application" "app" {
  provider    = aws.application
  name        = var.application_name
  description = "Checklist App Runner service and related resources (env:sbx)"
}

resource "aws_servicecatalogappregistry_attribute_group" "metadata" {
  provider    = aws.application
  name        = "${var.application_name}-metadata"
  description = "Metadata attributes for ${var.application_name}"
  attributes = jsonencode({
    application   = var.application_name
    environment   = local.common_tags["Environment"]
    owner         = local.common_tags["Owner"]
    costCenter    = local.common_tags["CostCenter"]
    ecrRepository = var.ecr_repository_name
  })
}

resource "aws_servicecatalogappregistry_attribute_group_association" "metadata_assoc" {
  provider           = aws.application
  application_id     = aws_servicecatalogappregistry_application.app.id
  attribute_group_id = aws_servicecatalogappregistry_attribute_group.metadata.id
}
