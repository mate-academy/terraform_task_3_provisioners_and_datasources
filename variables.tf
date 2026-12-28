variable "resource_group_name" {
  type    = string
  default = "mate-azure-task-13"
}

variable "location" {
  type    = string
  default = "northeurope"
}

variable "vm_name" {
  type    = string
  default = "matebox"
}

variable "admin_username" {
  type    = string
  default = "azureuser"
}

variable "ssh_private_key_path" {
  type    = string
  default = "C:/Users/serge/.ssh/azure_task2"
}
