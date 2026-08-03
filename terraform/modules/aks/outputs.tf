output "kubelet_identity_object_id" {
  description = "The object ID of the kubelet identity, used for the Key Vault role assignment"
  value       = azurerm_kubernetes_cluster.this.kubelet_identity[0].object_id
}

