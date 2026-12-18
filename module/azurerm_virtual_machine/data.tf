data "azurerm_network_interface" "nic_data_block" {
    for_each = var.vms
  name                = each.value.nic_name
  resource_group_name = each.value.resource_group_name
}
data "azurerm_key_vault" "kv_block" {
  for_each = var.vms
  name                = each.value.keyvault_name
  resource_group_name = each.value.resource_group_name
}

data "azurerm_key_vault_secret" "admin_username" {
  for_each = var.vms
  name         = each.value.admin_username
  key_vault_id = data.azurerm_key_vault.kv_block[each.key].id
}

data "azurerm_key_vault_secret" "admin_password" {
  for_each = var.vms
  name         = each.value.admin_password
  key_vault_id = data.azurerm_key_vault.kv_block[each.key].id


}

