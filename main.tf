module "resource_group" {
  source = "./terraform/modules/resource_group"

  resource_group_name = var.resource_group_name
  location            = var.location
  tags                = var.tags
}

module "network" {
  source = "./terraform/modules/network"

  resource_group_name   = module.resource_group.resource_group_name
  location              = module.resource_group.location
  tags                  = var.tags
  vnet_name             = var.vnet_name
  vnet_address_space    = var.vnet_address_space
  web_subnet_prefix     = var.web_subnet_prefix
  app_subnet_prefix     = var.app_subnet_prefix
  db_subnet_prefix      = var.db_subnet_prefix
  bastion_subnet_prefix = var.bastion_subnet_prefix
}

module "nsg" {
  source = "./terraform/modules/nsg"

  resource_group_name = module.resource_group.resource_group_name
  location            = module.resource_group.location

  web_subnet_id = module.network.web_subnet_id
  app_subnet_id = module.network.app_subnet_id
  db_subnet_id  = module.network.db_subnet_id
}
