
# Allow GitHub Actions to invalidate our CloudFront distribution
resource "aws_iam_policy" "github_cloudfront_invalidation" {
  name        = "github-actions-cloudfront-invalidation"
  description = "Allow GitHub Actions to invalidate the portfolio CloudFront distribution"

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Action = [
          "cloudfront:CreateInvalidation"
        ]

        Resource = aws_cloudfront_distribution.website.arn
      }
    ]
  })
}

# Attach CloudFront invalidation permission to GitHub Actions role
resource "aws_iam_role_policy_attachment" "github_cloudfront_invalidation" {
  role       = aws_iam_role.github_actions.name
  policy_arn = aws_iam_policy.github_cloudfront_invalidation.arn
}
