terraform {
  required_version = ">= 1.5"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Development account.
provider "aws" {
  region              = "us-east-1"
  allowed_account_ids = ["654654406580"]
}

# Production account.
provider "aws" {
  alias               = "prod"
  region              = "us-east-1"
  allowed_account_ids = ["141449707818"]
}

# Bucket for the report exports of the sample application, in development.
resource "aws_s3_bucket" "report_exports" {
  bucket_prefix = "report-exports-"
}

resource "aws_s3_bucket_public_access_block" "report_exports" {
  bucket = aws_s3_bucket.report_exports.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

# The same bucket in production.
resource "aws_s3_bucket" "report_exports_prod" {
  provider      = aws.prod
  bucket_prefix = "report-exports-prod-"
}

resource "aws_s3_bucket_public_access_block" "report_exports_prod" {
  provider = aws.prod
  bucket   = aws_s3_bucket.report_exports_prod.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}
