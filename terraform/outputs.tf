output "rg_name" {
  value = module.dev_resource_group.resource_group_name
}

output "location" {
  value = module.dev_resource_group.azure_rg_location
}

output "nsg-name" {
  value = module.dev_nsg.nsg_name
}

output "nsg_id" {
  value = module.dev_nsg.nsg_id
}

output "vnet_id" {
  value = module.dev_networking.vnet_id
}

output "subnet_id" {
  value = module.dev_networking.subnet_id
}

output "key_vault_id" {
  value = module.key_vault.key_vault_id # we need to enter the module name and the output name from module. 
}                                       # ex:module.key_vault---module name
# key_vault_id----output name from the key vault module

output "aks_id" {
  value = module.aks.aks_id
}

output "vm_size" {
  value = module.aks.vm_size
}

output "node_count" {
  value = module.aks.node_count
}

output "dns_prefix" {
  value = module.aks.aks_dns_name
}

output "acr_name" {
  value = module.acr.acr_name
}

output "acr_id" {
  value = module.acr.acr_id
}

output "login_server" {
  value = module.acr.acr_login_server
}