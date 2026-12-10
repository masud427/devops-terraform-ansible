
# GitHub Actions OIDC identity provider
resource "aws_iam_openid_connect_provider" "github" {
  url = "https://token.actions.githubusercontent.com"

  client_id_list = [
    "sts.amazonaws.com"
  ]
}

# Allow the specified GitHub repository and main branch to assume this role
resource "aws_iam_role" "github_actions" {
  name = "github-actions-s3-deploy"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Principal = {
          Federated = aws_iam_openid_connect_provider.github.arn
        }

        Action = "sts:AssumeRoleWithWebIdentity"

        Condition = {
          StringEquals = {
            "token.actions.githubusercontent.com:aud" = "sts.amazonaws.com"
            "token.actions.githubusercontent.com:sub" = "repo:masud427@55935920/devops-terraform-ansible@1488679690:ref:refs/heads/main"
          }
        }
      }
    ]
  })
}

# Permissions for S3 deployment
resource "aws_iam_policy" "github_s3_deploy" {
  name        = "github-actions-s3-deploy-policy"
  description = "Allow GitHub Actions to deploy website files to our S3 bucket"

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Action = [
          "s3:ListBucket"
        ]

        Resource = aws_s3_bucket.website.arn
      },
      {
        Effect = "Allow"

        Action = [
          "s3:PutObject",
          "s3:DeleteObject"
        ]

        Resource = "${aws_s3_bucket.website.arn}/*"
      }
    ]
  })
}

# Attach S3 deployment permissions to GitHub role
resource "aws_iam_role_policy_attachment" "github_s3_deploy" {
  role       = aws_iam_role.github_actions.name
  policy_arn = aws_iam_policy.github_s3_deploy.arn
}

