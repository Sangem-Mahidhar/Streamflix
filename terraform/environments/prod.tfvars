resource_group_name = "streamflix-prod-rg"
location            = "Central India"

vnet_name        = "prod_vnet"
address_space    = ["10.3.0.0/16"]
subnet_name      = "prod_subnet"
address_prefixes = ["10.3.0.0/24"]

key_name = "streamflix-prod-kv"
sku_name = "standard"

nsg_name = "streamflix-prod-nsg"

aks_name   = "streamflix-prod-aks"
node_count = 2
dns_prefix = "streamflix-prod-dns"
vm_size    = "Standard_D2s_v3"

acr_name = "streamflixprodacr"
acr_sku  = "Standard"