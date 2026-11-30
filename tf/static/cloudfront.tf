module "cloudfront" {
  source = "../modules/cloudfront"

  name_prefix             = local.name_prefix
  domain_name             = var.domain_name
  aliases                 = local.aliases
  certificate_arn         = var.acm_certificate_arn
  origin_id               = local.cloudfront_origin_id
  origin_domain_name      = module.site_bucket.bucket_regional_domain_name
  content_security_policy = local.content_security_policy
  directories             = local.directories
}
