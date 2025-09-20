output "aws_s3_bucket" {
  value =  aws_s3_bucket.terraform_satet.id
  description = "The name S3 bucket"
}

output "dynamodb_table_name" {
  value       = aws_dynamodb_table.terraform_locks.id
  description = "The name of the DynamoDB table"
}