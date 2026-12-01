variable "azurerm_rg" {}

variable "vnets" {}

variable "subnet" {}

variable "postgres" {}

variable "web_app" {
  type = map(object({
    name                = string
    aspname             = string
    resource_group_name = string
    location            = string

    python_version = optional(string, null)
    node_version   = optional(string, null)

    app_command_line = optional(string, null)

  }))
}

variable "vms" {
  
}