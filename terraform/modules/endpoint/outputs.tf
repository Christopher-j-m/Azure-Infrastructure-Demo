output "private_ip_address" {
  value       = azurerm_private_endpoint.this.private_service_connection[0].private_ip_address
  description = "The private IP address of the private endpoint"
}

output "id" {
  value       = azurerm_private_endpoint.this.id
  description = "The ID of the private endpoint"
}