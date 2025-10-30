variable "git_lfs_username" {
  type        = string
  description = "Username for authenticating against Git LFS endpoint"
}

variable "git_lfs_password" {
  type        = string
  description = "Password for authenticating against Git LFS endpoint"
}

variable "lambda_name" {
  type        = string
  description = "Name of the Lambda function"
  default     = "EstrangedLfsSigningLambda"
}

variable "aws_region" {
  type    = string
  default = "us-west-2"
}
