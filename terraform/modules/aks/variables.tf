variable "cluster_name" {
  description = "The name of the AKS cluster"
  type        = string
}

variable "location" {
  description = "The location of the AKS cluster"
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group"
  type        = string
}

variable "tags" {
  description = "The tags for the AKS cluster"
  type        = map(string)
}

variable "default_node_pool_node_count" {
  description = "The number of nodes in the default node pool"
  type        = number
}

variable "default_node_pool_vm_size" {
  description = "The size of the VMs in the default node pool"
  type        = string
}

variable "aks_subnet_id" {
  description = "The ID of the subnet for the AKS cluster"
  type        = string
}

variable "service_cidr" {
  description = "The CIDR for the AKS service network"
  type        = string
}

variable "dns_service_ip" {
  description = "The DNS service IP for the AKS cluster"
  type        = string
}