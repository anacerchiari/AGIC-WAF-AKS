variable "resource_group" {
  type    = string
  default = "rg-aks-appgw"
}

variable "location" {
  type    = string
  default = "eastus"
}

variable "vnet_name" {
  type    = string
  default = "aks-vnet"
}

variable "subnet_name" {
  type    = string
  default = "aks-subnet"
}

variable "appgw_subnet_name" {
  type    = string
  default = "appgw-subnet"
}

variable "appgw_name" {
  type    = string
  default = "appgw"
}