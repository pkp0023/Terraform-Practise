variable "Details" {
    type = string
}

output "print_Country_name" {
    value = "my name is ${var.Details} "
}