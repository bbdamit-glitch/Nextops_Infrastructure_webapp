module "azurerm_rg" {
  source = "../../modules/azurerm_rg"
  rgs    = var.azurerm_rg
}

module "azurerm_postgressdb" {
  depends_on = [ module.azurerm_rg ]
  source   = "../../modules/azurerm_postgressdb"
  postgres = var.postgres
}

module "azurerm_webapp" {
   depends_on = [ module.azurerm_rg ]
  source  = "../../modules/azurerm_webapp"
  web_app = var.web_app
}