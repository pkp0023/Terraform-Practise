# variable users {
#      type = list

# }
# output printfirst {
#     value = "first user is ${var.users[1]}"
# }

variable "availability_zones" {

  type = list
  default = ["ap-south-1a", "ap-south-1b", "ap-south-1c"]

}

output "first_availability_zone" {
  value = "first availability zone is ${var.availability_zones[0]}"
}

