variable "region" {
  type    = string
  default = "eu-central-1"
}

variable "env" {
  type    = string
  default = "dev"
}

variable "allowed_ssh_cidrs" {
  type        = list(string)
  description = "Sieci (CIDR) biura/VPN, z których dozwolony jest dostęp SSH do serwera aplikacji."
  default     = ["10.0.0.0/8"]
}
