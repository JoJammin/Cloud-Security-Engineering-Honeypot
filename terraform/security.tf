# Network Security Group
resource "azurerm_network_security_group" "honeypot" {
  name                = "nsg-honeypot"
  location            = var.location
  resource_group_name = azurerm_resource_group.main.name

  tags = azurerm_resource_group.main.tags
}

# Allow administrative SSH from trusted IP
resource "azurerm_network_security_rule" "allow_admin_ssh" {
  name                        = "AllowAdminSSH"
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "22"
  source_address_prefix       = var.admin_source_ip
  destination_address_prefix  = "*"
  resource_group_name         = azurerm_resource_group.main.name
  network_security_group_name = azurerm_network_security_group.honeypot.name

}

# Prevent external access to Cowrie
resource "azurerm_network_security_rule" "deny_cowrie_ssh" {
  name                        = "DenyCowrieSSH"
  priority                    = 200
  direction                   = "Inbound"
  access                      = "Deny"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "2222"
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
  resource_group_name         = azurerm_resource_group.main.name
  network_security_group_name = azurerm_network_security_group.honeypot.name
}

# Deny all remaining inbound traffic
resource "azurerm_network_security_rule" "deny_all_inbound" {
  name                        = "DenyAllInbound"
  priority                    = 300
  direction                   = "Inbound"
  access                      = "Deny"
  protocol                    = "*"
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
  resource_group_name         = azurerm_resource_group.main.name
  network_security_group_name = azurerm_network_security_group.honeypot.name
}

# Associate NSG with honeypot subnet
resource "azurerm_subnet_network_security_group_association" "honeypot" {
  subnet_id                 = azurerm_subnet.honeypot.id
  network_security_group_id = azurerm_network_security_group.honeypot.id

  depends_on = [
    azurerm_network_security_rule.allow_admin_ssh,
    azurerm_network_security_rule.deny_cowrie_ssh,
    azurerm_network_security_rule.deny_all_inbound
  ]
}
