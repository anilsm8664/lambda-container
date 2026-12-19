variable "vpc_cidr" { type = string }
variable "memory_size" { type = number }
variable "timeout" { type = number }
variable "image_tag" {
  type    = string
  default = "latest"
}