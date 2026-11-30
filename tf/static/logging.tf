data "aws_caller_identity" "current" {}

locals {
  log_region     = "us-east-1"
  log_bucket_arn = "arn:aws:s3:::limanix-cloudfront-logs-${data.aws_caller_identity.current.account_id}"
}

resource "aws_cloudwatch_log_delivery_source" "site" {
  region       = local.log_region
  name         = "${local.name_prefix}-access"
  log_type     = "ACCESS_LOGS"
  resource_arn = module.cloudfront.arn
}

resource "aws_cloudwatch_log_delivery_destination" "site" {
  region        = local.log_region
  name          = aws_cloudwatch_log_delivery_source.site.name
  output_format = "json"

  delivery_destination_configuration {
    destination_resource_arn = local.log_bucket_arn
  }
}

resource "aws_cloudwatch_log_delivery" "site" {
  region                   = local.log_region
  delivery_source_name     = aws_cloudwatch_log_delivery_source.site.name
  delivery_destination_arn = aws_cloudwatch_log_delivery_destination.site.arn
  record_fields = [
    "date", "time", "x-host-header", "cs-method", "cs-uri-stem", "sc-status",
    "cs(User-Agent)", "c-ip", "x-edge-detailed-result-type", "x-edge-request-id",
  ]

  s3_delivery_configuration {
    suffix_path = "/${local.name_prefix}/{yyyy}/{MM}/{dd}"
  }
}
