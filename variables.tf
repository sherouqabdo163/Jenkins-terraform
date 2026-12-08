variable "cidr_block" {
  type = string
}
variable "sub_pub_cidr_list" {
    type = list(string)
  
}

variable "sub_priv_cidr_list" {
    type = list(string)
}

variable "priv_azs" {
    type = list(string)
}

variable "pub_azs" {
    type = list(string)
}

# variable "ami_id" {
#   description = "Amazon Linux AMI ID"
#   type        = string
# }
  # variable "pub_cidr_block1" {
  #   type = string

  # }

  # variable "pub_cidr_block2" {
  #   type = string

  # }

  # variable "priv_cidr_block1" {
  #   type = string

  # }

  # variable "priv_cidr_block2" {
  #   type = string

  # }

  # variable env  {
  #   type = string
  # }

