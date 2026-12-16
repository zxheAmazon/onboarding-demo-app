terraform {
  required_version = ">= 1.5"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

# Bucket for the report exports of the sample application.
resource "aws_s3_bucket" "report_exports" {
  bucket_prefix = "report-exports-"

  tags = {
    purpose = "report-exports"
  }
}

resource "aws_s3_bucket_public_access_block" "report_exports" {
  bucket = aws_s3_bucket.report_exports.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}
