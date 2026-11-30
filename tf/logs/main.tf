data "aws_caller_identity" "current" {}

locals {
  log_region      = "us-east-1"
  account_id      = data.aws_caller_identity.current.account_id
  bucket_name     = "limanix-cloudfront-logs-${local.account_id}"
  bucket_arn      = "arn:aws:s3:::${local.bucket_name}"
  delivery_source = "arn:aws:logs:${local.log_region}:${local.account_id}:delivery-source:limanix-*"
  retention_days  = 30

  tags = {
    ManagedBy  = "Terraform"
    Project    = "limanix"
    Repository = "limanix/site"
    Site       = "shared"
  }
}

data "aws_iam_policy_document" "log_delivery" {
  statement {
    sid    = "AWSLogDeliveryAclCheck"
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["delivery.logs.amazonaws.com"]
    }

    actions   = ["s3:GetBucketAcl", "s3:ListBucket"]
    resources = [local.bucket_arn]

    condition {
      test     = "ArnLike"
      variable = "aws:SourceArn"
      values   = [local.delivery_source]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:SourceAccount"
      values   = [local.account_id]
    }
  }

  statement {
    sid    = "AWSLogDeliveryWrite"
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["delivery.logs.amazonaws.com"]
    }

    actions   = ["s3:PutObject"]
    resources = ["${local.bucket_arn}/*"]

    condition {
      test     = "ArnLike"
      variable = "aws:SourceArn"
      values   = [local.delivery_source]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:SourceAccount"
      values   = [local.account_id]
    }

    condition {
      test     = "StringEquals"
      variable = "s3:x-amz-acl"
      values   = ["bucket-owner-full-control"]
    }
  }
}

module "log_archive" {
  source = "../modules/s3"

  bucket_name      = local.bucket_name
  expiration_days  = local.retention_days
  policy_documents = [data.aws_iam_policy_document.log_delivery.json]
}
