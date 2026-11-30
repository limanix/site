output "site_bucket_name" {
  description = "S3 bucket receiving the built site."
  value       = module.site_bucket.id
}

output "cloudfront_distribution_id" {
  description = "CloudFront distribution invalidated after each deployment."
  value       = module.cloudfront.id
}

output "cloudfront_distribution_arn" {
  description = "CloudFront distribution ARN."
  value       = module.cloudfront.arn
}

output "cloudfront_domain_name" {
  description = "CloudFront domain name."
  value       = module.cloudfront.domain_name
}

output "cloudfront_hosted_zone_id" {
  description = "CloudFront hosted zone ID."
  value       = module.cloudfront.hosted_zone_id
}
