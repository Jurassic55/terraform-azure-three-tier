variable "resource_group_name" {
  description = "Name of the Resource Group"
  type        = string
}

variable "location" {
  description = "Azure Region"
  type        = string
}

variable "tags" {
  description = "tags"
  type        = map(string)
}


variable "vnet_name" {
  description = "Name of the Virtual Network"
  type        = string
}

variable "vnet_address_space" {
  description = "Address space for the VNet"
  type        = list(string)
}

variable "web_subnet_prefix" {
  description = "CIDR for Web Subnet"
  type        = list(string)
}

variable "app_subnet_prefix" {
  description = "CIDR for App Subnet"
  type        = list(string)
}

variable "db_subnet_prefix" {
  description = "CIDR for DB Subnet"
  type        = list(string)
}

variable "bastion_subnet_prefix" {
  description = "CIDR for Bastion Subnet"
  type        = list(string)
}

