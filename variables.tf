variable "region" {
  type    = string
  default = "eu-central-1"
}

variable "env" {
  type    = string
  default = "dev"
}

variable "allowed_admin_cidrs" {
  type        = list(string)
  description = "Sieci (CIDR) z dostępem do SSH (22) i Postgresa (5432) na aws_security_group.app, np. firmowy VPN/biuro lub VPC. Nigdy 0.0.0.0/0."
  default     = ["10.0.0.0/8"]
}
