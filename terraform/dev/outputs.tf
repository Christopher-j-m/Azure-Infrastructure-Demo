output "akv_endpoint_ip" {
  description = "The private IP address of the AKV private endpoint"
  value       = module.akv_private_endpoint.private_ip_address
}

output "sa_endpoint_ip" {
  description = "The private IP address of the SA private endpoint"
  value       = module.sa_private_endpoint.private_ip_address
}

output "akv_name" {
  description = "The name of the Key Vault"
  value       = module.akv.key_vault_name
}