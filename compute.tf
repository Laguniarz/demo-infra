data "aws_ami" "al2023" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}

# Środowisko dev, z którego korzystają 2 osoby w godzinach pracy.
resource "aws_instance" "app" {
  ami                    = data.aws_ami.al2023.id
  instance_type          = "m5.4xlarge"
  vpc_security_group_ids = [aws_security_group.app.id]

  root_block_device {
    volume_size = 200
    volume_type = "gp2"
  }
}

resource "aws_db_instance" "app" {
  identifier                  = "app-${var.env}"
  engine                      = "postgres"
  instance_class              = "db.r6g.2xlarge"
  allocated_storage           = 100
  username                    = "app"
  manage_master_user_password = true
  publicly_accessible         = false
  storage_encrypted           = false
  skip_final_snapshot         = true
  vpc_security_group_ids      = [aws_security_group.app.id]
}
