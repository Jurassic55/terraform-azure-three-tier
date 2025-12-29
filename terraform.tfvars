resource_group_name = "rg-3tier-prod-001"
location            = "centralindia"
tags = {
  Environment = "Production"
  Project     = "3-Tier-Infrastructure"
}
vnet_name          = "vnet-3tier-prod"
vnet_address_space = ["10.0.0.0/16"]

web_subnet_prefix     = ["10.0.1.0/24"]
app_subnet_prefix     = ["10.0.2.0/24"]
db_subnet_prefix      = ["10.0.3.0/24"]
bastion_subnet_prefix = ["10.0.4.0/24"]

