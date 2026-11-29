resource "azurerm_resource_group" "main" {
  name     = "rg-cloudsecops-dev"
  location = "westus2"

  tags = {
    project     = "CloudSecOps"
    environment = "development"
    managed_by  = "Terraform"

  }
}
