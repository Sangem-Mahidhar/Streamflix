resource_group_name = "streamflix-test-rg"
location            = "Central India"

vnet_name        = "test_vnet"
address_space    = ["10.2.0.0/16"]
subnet_name      = "test_subnet"
address_prefixes = ["10.2.0.0/24"]

key_name = "streamflix-test-kv"
sku_name = "standard"

nsg_name = "streamflix-test-nsg"

aks_name   = "streamflix-test-aks"
node_count = 1
dns_prefix = "streamflix-test-dns"
vm_size    = "Standard_D2s_v3"

acr_name = "streamflixtestacr"
acr_sku  = "Standard"