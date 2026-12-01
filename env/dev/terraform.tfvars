azurerm_rg = {
  rg1 = {
    name     = "rg-nextops-ci-dev"
    location = "centralindia"
  }
}
  vnets = {
    spokevnet = {
      name                = "nextops-spokevnet"
      location            = "centralindia"
      resource_group_name = "rg-nextops-ci-dev"
    }
  }

  subnet = {
    subnet1 = {
    name                = "forntend-subnet"
    location            = "centralindia"
    resource_group_name = "rg-nextops-ci-dev"
    virtual_network_name = "nextops-spokevnet"
  }
  }

postgres = {
  psql = {
    name                    = "pospostgres-server"
    resource_group_name     = "rg-nextops-ci-dev"
    location                = "centralindia"
    pqsl_firewall_rule_name = "allowmypc"
    start_ip_address        = "122.172.201.18"
    end_ip_address          = "122.172.201.18"
  }
}

web_app = {
  webapp1 = {
    aspname             = "nextops_aps"
    resource_group_name = "rg-nextops-ci-dev"
    location            = "centralindia"
    name                = "amitbackendwebapp"
    app_command_line    = "python -m uvicorn main:app --host 0.0.0.0 --port 8000"
    python_version      = "3.12"
  }
  webapp2 = {
    aspname             = "nextops_aps2"
    resource_group_name = "rg-nextops-ci-dev"
    location            = "centralindia"
    name                = "frontendwebapp"
    app_command_line    = "pm2 serve /home/site/wwwroot --no-daemon --spa"
    node_version        = "24-lts"
  }
}

vms = {
  vm1 = {
    nic_name = "nextops-frontend-nic"
    location = "centralindia"
    rgname = "rg-nextops-ci-dev"
    subnetname = "forntend-subnet"
    vnetname = "nextops-spokevnet"
    pipname = "frontend-pip"
    nsgname = "frontendnsg"
    vmname = "nextops-frontend-vm"
    vmsize = "Standard_B2as_v2"
     }
}
