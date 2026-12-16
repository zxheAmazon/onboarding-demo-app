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
}

resource "aws_s3_bucket_public_access_block" "report_exports" {
  bucket = aws_s3_bucket.report_exports.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# Access logs of the report exports bucket (Security Hub control S3.9).
resource "aws_s3_bucket" "access_logs" {
  bucket_prefix = "report-exports-logs-"
}

resource "aws_s3_bucket_public_access_block" "access_logs" {
  bucket = aws_s3_bucket.access_logs.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_logging" "report_exports" {
  bucket        = aws_s3_bucket.report_exports.id
  target_bucket = aws_s3_bucket.access_logs.id
  target_prefix = "report-exports/"
}

resource "aws_s3_bucket_logging" "access_logs" {
  bucket        = aws_s3_bucket.access_logs.id
  target_bucket = aws_s3_bucket.access_logs.id
  target_prefix = "self/"
}
