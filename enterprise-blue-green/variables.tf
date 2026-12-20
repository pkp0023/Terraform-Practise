
variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "enterprise-blue-green"
}

variable "vpc_cidr" {
  description = "CIDR range for our VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR range for our public subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "availability_zone" {
  description = "AWS availability zone"
  type        = string
  default     = "ap-south-1a"
}

variable "allowed_ssh_cidr" {
  description = "Your public IP address in CIDR notation"
  type        = string
}
