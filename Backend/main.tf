provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "bucket" {
    bucket = "eks"

    tags = {
      name = "eks"
      Enviornment = "uat"
    }
}

resource "aws_dynamodb_table" "dynamo" {
    name = "terra-lock"
    hash_key = "lockID"
    billing_mode = "PAY_PER_REQUEST"
    
    attribute {
      name = "lockID"
      type = "S"
    }
}