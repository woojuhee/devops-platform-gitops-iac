variable "project_id" {
  description = "GCP project ID."
  type        = string
}

variable "project_name" {
  description = "Prefix used for GCP resource names."
  type        = string
  default     = "gitops-gke"
}

variable "region" {
  description = "GCP region for the GKE cluster."
  type        = string
  default     = "asia-northeast3"
}

variable "node_locations" {
  description = "Zones used by the GKE node pool."
  type        = list(string)
  default     = ["asia-northeast3-a", "asia-northeast3-b"]
}

variable "network_cidr" {
  description = "CIDR block for the custom VPC subnet."
  type        = string
  default     = "10.20.0.0/20"
}

variable "pods_cidr" {
  description = "Secondary range for pods."
  type        = string
  default     = "10.21.0.0/16"
}

variable "services_cidr" {
  description = "Secondary range for services."
  type        = string
  default     = "10.22.0.0/20"
}

variable "node_count" {
  description = "Number of nodes in the primary node pool."
  type        = number
  default     = 2
}

variable "machine_type" {
  description = "Machine type for the GKE node pool."
  type        = string
  default     = "e2-standard-2"
}

variable "master_authorized_networks" {
  description = "Optional CIDR ranges allowed to access the GKE control plane."
  type = list(object({
    cidr_block   = string
    display_name = string
  }))
  default = []
}

variable "tags" {
  description = "Optional labels/tags."
  type        = map(string)
  default = {
    environment = "portfolio"
    managed_by  = "terraform"
  }
}
