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
  description = "Sieci (CIDR) z dostępem do SSH (22) i PostgreSQL (5432) na serwerze aplikacji. Nigdy 0.0.0.0/0."
  default     = ["10.0.0.0/8"]
}
