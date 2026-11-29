resource "azurerm_virtual_network" "main" {
  name                = "vnet-cloudsecops-dev"
  location            = var.location
  resource_group_name = azurerm_resource_group.main.name
  address_space       = ["10.0.0.0/16"]


  tags = azurerm_resource_group.main.tags
}

resource "azurerm_subnet" "honeypot" {
  name                            = "snet-honeypot"
  resource_group_name             = azurerm_resource_group.main.name
  virtual_network_name            = azurerm_virtual_network.main.name
  address_prefixes                = ["10.0.1.0/24"]
  default_outbound_access_enabled = false
}

resource "azurerm_public_ip" "honeypot" {
  name                = "pip-honeypot"
  resource_group_name = azurerm_resource_group.main.name
  location            = var.location
  allocation_method   = "Static"
  sku                 = "Standard"
  ip_version          = "IPv4"

  tags = azurerm_resource_group.main.tags
}


resource "azurerm_network_interface" "honeypot" {
  name                = "nic-honeypot"
  location            = var.location
  resource_group_name = azurerm_resource_group.main.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.honeypot.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.honeypot.id
  }

  tags = azurerm_resource_group.main.tags

  depends_on = [
    azurerm_subnet_network_security_group_association.honeypot
  ]
}
