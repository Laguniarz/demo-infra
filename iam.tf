# Użytkownik dla skryptu backupu. "Dam mu admina, potem zawężę."
resource "aws_iam_user" "backup" {
  name = "backup-script"
}

resource "aws_iam_user_policy" "backup" {
  name = "backup-all"
  user = aws_iam_user.backup.name
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = "*"
      Resource = "*"
    }]
  })
}
