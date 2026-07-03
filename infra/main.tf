terraform {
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

resource "aws_s3_bucket" "raw_data" {
  bucket = "nazish-marketing-raw-data"  # must be globally unique across ALL of AWS

  tags = {
    Project     = "marketing-data-pipeline"
    Environment = "dev"
  }
}

resource "aws_s3_bucket_versioning" "raw_data_versioning" {
  bucket = aws_s3_bucket.raw_data.id

  versioning_configuration {
    status = "Enabled"
  }
}

output "bucket_name" {
  value = aws_s3_bucket.raw_data.bucket
}

output "bucket_arn" {
  value = aws_s3_bucket.raw_data.arn
}
