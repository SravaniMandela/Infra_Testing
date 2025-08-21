terraform {
  required_version = ">= 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "random_id" "bucket_suffix" {
  byte_length = 8
}

resource "aws_s3_bucket" "test_bucket" {
  bucket = "test-bucket-${random_id.bucket_suffix.hex}"
  
  tags = {
    Name        = "Test Bucket"
    Environment = "Test"
    Project     = "Terratest Demo"
  }
}

resource "aws_s3_bucket_acl" "test_bucket_acl" {
  bucket = aws_s3_bucket.test_bucket.id
  acl    = "private"
}

resource "aws_s3_object" "test_file" {
  bucket = aws_s3_bucket.test_bucket.id
  key    = "test-file.txt"
  source = "test-file.txt"
  etag   = filemd5("test-file.txt")
}

resource "aws_s3_object" "sample_file" {
  bucket = aws_s3_bucket.test_bucket.id
  key    = "sample.txt"
  content = "This is a sample file content"
  etag   = md5("This is a sample file content")
}