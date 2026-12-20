variable "instance_type" {
    type = map(string)
    default = {
        web = "t2.micro"
        app = "t2.small"
        db  = "t2.medium"
    }
}

variable "environment" {
    type = string
}

output "instance_type_output" {
    value =  "Instance type for ${var.environment} is ${var.instance_type[var.environment]}"
}