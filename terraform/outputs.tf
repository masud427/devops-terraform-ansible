output "github_actions_role_arn" {
  description = "IAM role ARN for GitHub Actions deployment"
  value       = aws_iam_role.github_actions.arn
}

output "s3_bucket_name" {
  description = "S3 bucket used for website deployment"
  value       = aws_s3_bucket.website.bucket
}
