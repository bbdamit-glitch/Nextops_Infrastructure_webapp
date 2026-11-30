resource "azurerm_service_plan" "app_service_plan" {
for_each = var.web_app
  name                = each.value.aspname
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  os_type             = "Linux"
  sku_name            = "B1"
}

resource "azurerm_linux_web_app" "aps_web_app" {
    for_each = var.web_app
  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  service_plan_id     = azurerm_service_plan.app_service_plan[each.key].id
  site_config {
    always_on = true


    application_stack {
      python_version = each.value.python_version
      node_version = each.value.node_version
    }
    app_command_line = each.value.app_command_line
  }
  app_settings = {
    SCM_DO_BUILD_DURING_DEPLOYMENT = "true"
  }
  }
