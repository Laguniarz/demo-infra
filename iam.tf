# Użytkownik dla skryptu backupu. "Dam mu admina, potem zawężę."
resource "aws_iam_user" "backup" {
  name = "backup-script"
}

data "aws_caller_identity" "current" {}

resource "aws_iam_user_policy" "backup" {
  name = "backup-all"
  user = aws_iam_user.backup.name
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "RdsSnapshots"
        Effect = "Allow"
        Action = [
          "rds:CreateDBSnapshot",
          "rds:DescribeDBSnapshots",
        ]
        Resource = [
          aws_db_instance.app.arn,
          "arn:aws:rds:${var.region}:${data.aws_caller_identity.current.account_id}:snapshot:${aws_db_instance.app.identifier}-*",
        ]
      },
      {
        Sid      = "ReadExportsBucket"
        Effect   = "Allow"
        Action   = ["s3:ListBucket"]
        Resource = [aws_s3_bucket.customer_exports.arn]
      },
      {
        Sid      = "ReadExportsObjects"
        Effect   = "Allow"
        Action   = ["s3:GetObject"]
        Resource = ["${aws_s3_bucket.customer_exports.arn}/*"]
      },
    ]
  })
}
