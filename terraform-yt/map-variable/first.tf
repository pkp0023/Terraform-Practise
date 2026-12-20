variable "instance_type" {
    type  = map(string)
}

output "instance_type_output" {
    value = "Instance type for web is ${var.instance_type["web"]} , Instance type for app is ${var.instance_type["app"]} , Instance type for db is ${var.instance_type["db"]}"
}

variable "userage" {
    type = map(number)

    default = {
        gaurav = 20
        saurav = 30
    }
}

output "age-output" {
    value = "Age of gaurav is ${var.userage["gaurav"]} and age of saurav is ${var.userage["saurav"]}"
}