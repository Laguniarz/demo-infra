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
        Sid    = "RdsSnapshots"
        Effect = "Allow"
        Action = [
          "rds:CreateDBSnapshot",
          "rds:AddTagsToResource",
          "rds:DescribeDBInstances",
          "rds:DescribeDBSnapshots",
        ]
        Resource = [
          aws_db_instance.app.arn,
          "arn:aws:rds:${var.region}:${data.aws_caller_identity.current.account_id}:snapshot:${aws_db_instance.app.identifier}-*",
        ]
      },
      {
        Sid    = "EbsSnapshots"
        Effect = "Allow"
        Action = [
          "ec2:CreateSnapshot",
          "ec2:CreateTags",
        ]
        Resource = [
          "arn:aws:ec2:${var.region}:${data.aws_caller_identity.current.account_id}:volume/*",
          "arn:aws:ec2:${var.region}::snapshot/*",
        ]
      },
      {
        Sid    = "ReadOnlyDescribe"
        Effect = "Allow"
        Action = [
          "ec2:DescribeVolumes",
          "ec2:DescribeSnapshots",
        ]
        Resource = "*"
      },
    ]
  })
}

data "aws_caller_identity" "current" {}
