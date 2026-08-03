output "aks_endpoint_ip" {
  description = "The private IP address of the AKS private endpoint"
  value       = module.akv_private_endpoint.private_ip_address
}