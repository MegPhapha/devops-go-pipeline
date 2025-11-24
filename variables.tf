variable "aws_region" {
  default = "us-east-1"
}

variable "trusted_ip" {
  description = "IP allowed to SSH and access HTTPS"
  default     = "143.105.209.223/32" # Replace with your trusted IP
}
