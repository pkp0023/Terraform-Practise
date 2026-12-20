terraform {
  backend "s3" {
    bucket = "pandey-terraform-state-buckets"
    key    = "terraform.tfstate"
    region = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}







provider "aws" {
  region = "ap-south-1"
}



resource "aws_instance" "my_instance" {
ami           = "ami-0cd977c8141478382"
instance_type = terraform.workspace == "prod-workspace" ? "t3.small" : "t3.micro"
  tags = {
    Name        = "PaymentApp-${terraform.workspace}"
    Environment = terraform.workspace
  }

}