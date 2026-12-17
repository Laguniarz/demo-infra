# Bucket na eksport danych klientów. Ktoś kiedyś otworzył go "na chwilę" dla partnera.
resource "aws_s3_bucket" "customer_exports" {
  bucket_prefix = "acme-customer-exports-"
}

resource "aws_s3_bucket_public_access_block" "customer_exports" {
  bucket                  = aws_s3_bucket.customer_exports.id
  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

# Dysk po starym serwerze raportów. Nikt go nie podpiął od miesięcy.
resource "aws_ebs_volume" "old_reports" {
  availability_zone = "${var.region}a"
  size              = 500
  type              = "io1"
  iops              = 3000
}
