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
  description = "Zaufane sieci (np. VPN biura lub VPC), z których dozwolony jest dostęp do SSH (22) i Postgresa (5432)."
  default     = ["10.0.0.0/8"]
}
