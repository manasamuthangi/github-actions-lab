terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-2"
}

resource "aws_s3_bucket" "ci_demo" {
  bucket_prefix = "manas-ci-demo-"
  force_destroy = true

  tags = {
    Environment = "CI-Test"
    ManagedBy   = "Terraform"
  }
}