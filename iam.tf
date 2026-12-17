# Użytkownik dla skryptu backupu. "Dam mu admina, potem zawężę."
resource "aws_iam_user" "backup" {
  name = "backup-script"
}

resource "aws_iam_user_policy" "backup" {
  name = "backup-all"
  user = aws_iam_user.backup.name
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid      = "ListBackupBucket"
        Effect   = "Allow"
        Action   = ["s3:ListBucket", "s3:GetBucketLocation"]
        Resource = aws_s3_bucket.customer_exports.arn
      },
      {
        Sid      = "ReadWriteBackupObjects"
        Effect   = "Allow"
        Action   = ["s3:GetObject", "s3:PutObject"]
        Resource = "${aws_s3_bucket.customer_exports.arn}/*"
      }
    ]
  })
}
