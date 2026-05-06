variable "vsphere_user" {
  description = "vSphere username."
  type        = string
}

variable "vsphere_password" {
  description = "vSphere password."
  type        = string
  sensitive   = true
}

variable "vsphere_server" {
  description = "vCenter server hostname or IP."
  type        = string
}

variable "allow_unverified_ssl" {
  description = "Allow self-signed or unverified SSL certificates."
  type        = bool
  default     = true
}

variable "datacenter_name" {
  description = "vSphere datacenter name."
  type        = string
}

variable "cluster_name" {
  description = "vSphere cluster name."
  type        = string
}

variable "datastore_name" {
  description = "Datastore name."
  type        = string
}

variable "network_name" {
  description = "Port group / network name."
  type        = string
}

variable "template_name" {
  description = "VM template name."
  type        = string
}

variable "vm_name" {
  description = "New VM name."
  type        = string
  default     = "gitops-vm"
}

variable "num_cpus" {
  description = "Number of vCPUs."
  type        = number
  default     = 2
}

variable "memory_mb" {
  description = "Memory size in MB."
  type        = number
  default     = 4096
}

variable "disk_size_gb" {
  description = "Primary disk size in GB."
  type        = number
  default     = 40
}
