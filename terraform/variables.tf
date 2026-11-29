variable "location" {
  type        = string
  description = "Location for my resource group for azure"
  default     = "northcentralus"
}

variable "admin_source_ip" {
  description = "Trusted public IPv4 CIDR for administrative SSH"
  type        = string

  validation {
    condition = (
      can(cidrnetmask(var.admin_source_ip)) &&
      endswith(var.admin_source_ip, "/32")
    )

    error_message = "Provide a valid IPv4 address with a /32 prefix."
  }
}

variable "vm_size" {
  description = "Azure virtual machine size"
  type        = string
  default     = "Standard_B2ats_V2"
}

variable "admin_username" {
  type    = string
  default = "azureadmin"
}

variable "ssh_public_key_path" {
  description = "Path to the administrative SSH public key"
  type        = string
  default     = "~/.ssh/cloudsecops_azure.pub"
}
