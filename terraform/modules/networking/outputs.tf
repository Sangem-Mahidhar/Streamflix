output "vnet_name" {
  value = azurerm_virtual_network.vnet.name
}

output "location" {
  value = azurerm_virtual_network.vnet.location
}

output "vnet_rg_name" {
  value = azurerm_virtual_network.vnet.resource_group_name
}

output "vnet_id" {
  value = azurerm_virtual_network.vnet.id
}

output "subnet_name" {
  value = azurerm_subnet.subnet.name
}

output "subnet_id" {
  value = azurerm_subnet.subnet.id
}