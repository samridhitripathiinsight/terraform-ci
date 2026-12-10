#commit
#test ci 2

resource "azurerm_resource_group" "main-rg" {
  name     = var.resource_group_name
  location = var.resource_group_location
}

module "storage" {
  for_each = toset(var.storage_account_names)

  source = "./modules/storages"

  storage_account_name = each.value
  resource_group_name  = var.resource_group_name
  location             = var.resource_group_location
}