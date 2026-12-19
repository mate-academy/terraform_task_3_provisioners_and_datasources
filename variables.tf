variable "prefix" {
  default = "tfvmex"
}

variable "resource_group_name" {
  default = "nginx_vm"
}

variable "vm_size" {
  default = "Standard_B1s"
}

variable "admin_username" {
  default = "azureuser"
}

variable "ssh_public_key_path" {
  default = "~/.ssh/terraform_vm.pub"
}

variable "ssh_private_key_path" {
  default = "~/.ssh/terraform_vm"
}

variable "allowed_ssh_ip" {
  type = string
}

