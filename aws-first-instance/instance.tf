# resource "aws_instance" "example" {
#   ami           = "ami-02f853b31ccb5871f"
#   instance_type = "t3.micro"

#   tags = {
#     Name = "first-tf-instance"
#   }
# }


# output "keyname" {
#     value  = "${aws_key_pair.key-tf.key_name}"
# }
# data "aws_ami" "ubuntu" {
#   #   executable_users = ["self"]
#   most_recent = true
#   #   name_regex       = "^myami-[0-9]{3}"
#   owners = ["099720109477"]

#   filter {
#     name   = "name"
#     values = ["${var.image_name}"]
#   }

#   filter {
#     name   = "root-device-type"
#     values = ["ebs"]
#   }

#   filter {
#     name   = "virtualization-type"
#     values = ["hvm"]
#   }

#   #   filter {
#   #   name   = "architecture"
#   #   values = ["x86_64"]
#   # }
# }

# output "ami_id" {
#   value = data.aws_ami.ubuntu.id
# }


resource "aws_instance" "web" {
  ami           = "ami-02f853b31ccb5871f"
  instance_type = "${var.instance_type}"
  key_name      = "key-tf"
  vpc_security_group_ids = [
    aws_security_group.allow_tls.id
  ]
  tags = {
    Name = "first-tf_instance"
  }
  user_data = file("${path.module}/script.sh")

  provisioner "file" {
    source      = "script.sh"
    destination = "/home/ubuntu/script.sh"
  }

  provisioner "local-exec" {
    command = "echo ${self.public_ip} > public_ip.txt"
  }

  provisioner "local-exec" {
    working_dir = "D:\\ip_address"
    command     = "echo ${self.public_ip} > mypublicip.txt"
  }

  provisioner "local-exec" {
    interpreter = ["python", "-c"]
    command     = "print('HelloWorld')"
  }

  provisioner "local-exec" {
    command = "echo 'instance has been created' > instance_status.txt"
  }

  provisioner "local-exec" {
    when    = destroy
    command = "echo 'instance has been destroyed' > instance_status.txt"
  }


  connection {
    type        = "ssh"
    user        = "ubuntu"
    private_key = file("${path.module}/id_rsa")
    host        = self.public_ip
  }

}




