module "azurerm_rg" {
  source = "../../modules/azurerm_rg"
  rgs    = var.azurerm_rg
}

module "azurerm_vnet" {
   depends_on = [module.azurerm_rg]
  source = "../../modules/azurerm_vnet"
  vnet   = var.vnets
}

module "azurerm_subnet" {
   depends_on = [module.azurerm_vnet]
  source = "../../modules/azurerm_subnet"
  subnet = var.subnet
}

module "azurerm_postgressdb" {
  depends_on = [module.azurerm_rg]
  source     = "../../modules/azurerm_postgressdb"
  postgres   = var.postgres
}

module "azurerm_webapp" {
  depends_on = [module.azurerm_rg]
  source     = "../../modules/azurerm_webapp"
  web_app    = var.web_app
}

module "azurerm_linux_virtual_machine" {
  depends_on = [ module.azurerm_subnet]
  source = "../../modules/azurerm_linux_vm"
  vms = var.vms
}