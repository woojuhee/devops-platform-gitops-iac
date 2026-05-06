variable "project_name" {
  description = "Prefix used for Azure resource names."
  type        = string
  default     = "gitops-aks"
}

variable "location" {
  description = "Azure region for the resources."
  type        = string
  default     = "koreacentral"
}

variable "admin_username" {
  description = "Linux admin username used for the node profile."
  type        = string
  default     = "azureuser"
}

variable "node_count" {
  description = "Number of nodes in the default node pool."
  type        = number
  default     = 2
}

variable "node_vm_size" {
  description = "VM size for the default node pool."
  type        = string
  default     = "Standard_D2s_v5"
}

variable "os_disk_size_gb" {
  description = "OS disk size for AKS nodes."
  type        = number
  default     = 60
}

variable "kubernetes_version" {
  description = "Optional AKS version. Use null to let Azure choose the default supported version."
  type        = string
  default     = null
}

variable "sku_tier" {
  description = "AKS SKU tier."
  type        = string
  default     = "Free"
}

variable "api_server_authorized_ip_ranges" {
  description = "Optional CIDR ranges allowed to access the public AKS API server."
  type        = set(string)
  default     = []
}

variable "tags" {
  description = "Optional tags."
  type        = map(string)
  default = {
    environment = "portfolio"
    managed_by  = "terraform"
  }
}
