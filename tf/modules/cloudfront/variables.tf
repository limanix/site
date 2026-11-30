variable "name_prefix" {
  description = "Prefix for CloudFront resource names"
  type        = string
  nullable    = false
}

variable "domain_name" {
  description = "Canonical hostname"
  type        = string
  nullable    = false
}

variable "aliases" {
  description = "Hostnames served by the distribution"
  type        = list(string)
  nullable    = false
}

variable "certificate_arn" {
  description = "ACM certificate ARN"
  type        = string
  nullable    = false
}

variable "origin_id" {
  description = "CloudFront origin ID"
  type        = string
  nullable    = false
}

variable "origin_domain_name" {
  description = "S3 bucket regional domain name used as origin"
  type        = string
  nullable    = false
}

variable "content_security_policy" {
  description = "Content-Security-Policy header value"
  type        = string
  nullable    = false
}

variable "directories" {
  description = "URI paths served as directories by the rewrite function"
  type        = map(bool)
  nullable    = false
}
