variable "region" {
  description = "The GCP region for the subnetwork."
  type        = string
  default     = "us-central1"
}

variable "network_name" {
  description = "The name of the VPC network."
  type        = string
  default     = "custom-vpc-network"
}

variable "subnet_name" {
  description = "The name of the subnetwork."
  type        = string
  default     = "custom-subnet-1"
}

variable "cidr" {
  description = "The IP CIDR range for the subnetwork."
  type        = string
  default     = "10.0.0.0/20"
}

variable "private_google_access" {
  description = "Whether VMs in this subnet can access Google services without public IP addresses."
  type        = bool
  default     = true
}
