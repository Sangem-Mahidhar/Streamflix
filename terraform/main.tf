module "dev_resource_group" {
  source = "./modules/resource-gorup"

  resource_group_name = var.resource_group_name
  location            = var.location
}

module "dev_networking" {
  source = "./modules/networking"

  vnet_name           = var.vnet_name
  location            = var.location
  resource_group_name = var.resource_group_name
  address_space       = var.address_space

  subnet_name      = var.subnet_name
  address_prefixes = var.address_prefixes
}

module "dev_nsg" {
  source = "./modules/nsg"

  nsg_name            = var.nsg_name
  location            = var.location
  resource_group_name = var.resource_group_name
  environment         = "dev"
}

resource "azurerm_subnet_network_security_group_association" "nsg_association" {
  subnet_id                 = module.dev_networking.subnet_id
  network_security_group_id = module.dev_nsg.nsg_id
}

module "key_vault" {
  source = "./modules/key_vault"

  key_name            = var.key_name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku_name            = var.sku_name
}

module "aks" {
  source = "./modules/aks"

  aks_name            = var.aks_name
  location            = var.location
  resource_group_name = var.resource_group_name
  node_count          = var.node_count
  vm_size             = var.vm_size
  dns_prefix          = var.dns_prefix
  subnet_id           = module.dev_networking.subnet_id
}

module "acr" {
  source = "./modules/acr"

  acr_name            = var.acr_name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = var.acr_sku
}

