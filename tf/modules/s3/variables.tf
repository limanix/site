variable "bucket_name" {
  description = "S3 bucket name"
  type        = string
  nullable    = false
}

variable "policy_documents" {
  description = "Bucket policy documents (JSON)"
  type        = list(string)
  default     = []
  nullable    = false
}

variable "expiration_days" {
  description = "Delete objects after this many days, null keeps them forever"
  type        = number
  default     = null
}

variable "abort_incomplete_upload_days" {
  description = "Days after which incomplete multipart uploads are aborted"
  type        = number
  default     = 7
  nullable    = false
}
