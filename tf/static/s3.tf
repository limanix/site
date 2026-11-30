data "aws_iam_policy_document" "site_read" {
  statement {
    sid    = "AllowCloudFrontReadOnly"
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }

    actions   = ["s3:GetObject"]
    resources = ["${module.site_bucket.arn}/*"]

    condition {
      test     = "StringEquals"
      variable = "AWS:SourceArn"
      values   = [module.cloudfront.arn]
    }
  }
}

module "site_bucket" {
  source = "../modules/s3"

  bucket_name      = var.site_bucket_name
  policy_documents = [data.aws_iam_policy_document.site_read.json]
}
