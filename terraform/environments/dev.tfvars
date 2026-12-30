resource_group_name = "streamflix-dev-rg"
location            = "Central India"

vnet_name        = "dev_vnet"
address_space    = ["10.1.0.0/16"]
subnet_name      = "dev_subnet"
address_prefixes = ["10.1.0.0/24"]

key_name = "streamflix-dev-kv"
sku_name = "standard"

nsg_name = "streamflix-dev-nsg"

aks_name   = "streamflix-dev-aks"
node_count = 1
dns_prefix = "streamflix-dev-dns"
vm_size    = "Standard_D2s_v3"

acr_name = "streamflixdevacr"
acr_sku  = "Standard"