resource "azurerm_key_vault" "key_vault" {
  name                          = var.key_vault_name
  tenant_id                     = var.tenant_id
  location                      = var.location
  sku_name                      = var.sku
  resource_group_name           = var.resource_group_name
  tags                          = var.tags
  rbac_authorization_enabled    = var.rbac_authorization_enabled
  public_network_access_enabled = var.public_network_access_enabled
  soft_delete_retention_days    = var.soft_delete_retention_days
  purge_protection_enabled      = var.purge_protection_enabled
}

# Assign Key Vault Secrets Officer role to ourself
resource "azurerm_role_assignment" "secrets_officer_assign" {
  scope                = azurerm_key_vault.key_vault.id
  role_definition_name = var.kv_role_name
  principal_id         = var.kv_role_assignee_id
}
