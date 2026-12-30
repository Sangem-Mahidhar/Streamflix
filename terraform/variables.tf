variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "vnet_name" {
  type = string
}

variable "address_space" {
  type = list(string)
}

variable "subnet_name" {
  type = string
}

variable "address_prefixes" {
  type = list(string)
}

variable "nsg_name" {
  type = string
}

variable "key_name" {
  type = string
}

variable "sku_name" {
  type = string
}

variable "aks_name" {
  type = string
}

variable "node_count" {
  type = number
}

variable "vm_size" {
  type = string
}

variable "dns_prefix" {
  type = string
}

variable "acr_name" {
  type = string
}

variable "acr_sku" {
  type = string
}