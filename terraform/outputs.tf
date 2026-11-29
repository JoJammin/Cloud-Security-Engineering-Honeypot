output "vm_public_ip" {
  description = "Public IPv4 address of the honeypot VM"
  value       = azurerm_public_ip.honeypot.ip_address
}

output "vm_private_id" {
  description = "Private IPv4 address of the honeypot VM"
  value       = azurerm_network_interface.honeypot.private_ip_address
}

output "ssh_command" {
  description = "Command to connect to the Azure VM"
  value       = "ssh -i ~/.ssh/cloudsecops_azure ${var.admin_username} @${azurerm_public_ip.honeypot.ip_address}"

}
