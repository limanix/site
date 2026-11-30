output "log_bucket_name" {
  description = "S3 bucket receiving CloudFront access logs of every site."
  value       = module.log_archive.id
}

output "log_bucket_arn" {
  description = "ARN of the shared CloudFront log bucket."
  value       = module.log_archive.arn
}
