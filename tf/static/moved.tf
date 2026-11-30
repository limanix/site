# Resources moved into modules, drop after the change is applied in every state.

moved {
  from = aws_s3_bucket.site
  to   = module.site_bucket.aws_s3_bucket.this
}

moved {
  from = aws_s3_bucket_ownership_controls.site
  to   = module.site_bucket.aws_s3_bucket_ownership_controls.this
}

moved {
  from = aws_s3_bucket_public_access_block.site
  to   = module.site_bucket.aws_s3_bucket_public_access_block.this
}

moved {
  from = aws_s3_bucket_server_side_encryption_configuration.site
  to   = module.site_bucket.aws_s3_bucket_server_side_encryption_configuration.this
}

moved {
  from = aws_s3_bucket_lifecycle_configuration.site
  to   = module.site_bucket.aws_s3_bucket_lifecycle_configuration.this
}

moved {
  from = aws_s3_bucket_policy.site
  to   = module.site_bucket.aws_s3_bucket_policy.this
}

moved {
  from = aws_cloudfront_origin_access_control.site
  to   = module.cloudfront.aws_cloudfront_origin_access_control.site
}

moved {
  from = aws_cloudfront_cache_policy.site
  to   = module.cloudfront.aws_cloudfront_cache_policy.site
}

moved {
  from = aws_cloudfront_response_headers_policy.site
  to   = module.cloudfront.aws_cloudfront_response_headers_policy.site
}

moved {
  from = aws_cloudfront_function.uri_rewrite
  to   = module.cloudfront.aws_cloudfront_function.uri_rewrite
}

moved {
  from = aws_cloudfront_distribution.site
  to   = module.cloudfront.aws_cloudfront_distribution.site
}
