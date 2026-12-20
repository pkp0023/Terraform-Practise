variable "Name" {
    type = string
    default = "Aryan"

}

variable "age" {
    type = number
    default = 28
}


output "Details" {
    value = "my name is ${var.Name} and my age is ${var.age}"
}