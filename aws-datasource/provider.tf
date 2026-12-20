provider "aws" {
  region = "ap-south-1"
  #   access_key = var.access_key
  #   secret_key = var.secret_key

}
# variable "access_key" {
#   type = string
# }
# variable "secret_key" {
#   type = string
# }

data "aws_ami" "ubuntu" {
  #   executable_users = ["self"]
  most_recent = true
  #   name_regex       = "^myami-[0-9]{3}"
  owners = ["137112412989"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.12.20261127.0-kernel-6.1-arm64"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

output "ami_id" {
  value = data.aws_ami.ubuntu.id
}
