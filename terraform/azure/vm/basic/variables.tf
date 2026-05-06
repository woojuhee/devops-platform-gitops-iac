variable "project_name" {
  description = "Prefix used for Azure resource names."
  type        = string
  default     = "gitops-vm"
}

variable "location" {
  description = "Azure region for the resources."
  type        = string
  default     = "koreacentral"
}

variable "admin_username" {
  description = "Admin username for the Linux VM."
  type        = string
  default     = "azureuser"
}

variable "vm_size" {
  description = "Azure VM size."
  type        = string
  default     = "Standard_B2s"
}

variable "address_space" {
  description = "VNet CIDR block."
  type        = list(string)
  default     = ["10.10.0.0/16"]
}

variable "subnet_prefixes" {
  description = "Subnet CIDR block."
  type        = list(string)
  default     = ["10.10.1.0/24"]
}

variable "allowed_inbound_rules" {
  description = "Inbound firewall rules for the VM subnet."
  type = list(object({
    name        = string
    priority    = number
    port        = number
    source_cidr = string
    protocol    = optional(string, "Tcp")
    access      = optional(string, "Allow")
    destination = optional(string, "*")
  }))
  default = [
    {
      name        = "allow-ssh"
      priority    = 1001
      port        = 22
      source_cidr = "*"
      protocol    = "Tcp"
      access      = "Allow"
      destination = "*"
    }
  ]
}

variable "tags" {
  description = "Optional tags."
  type        = map(string)
  default = {
    environment = "portfolio"
    managed_by  = "terraform"
  }
}
