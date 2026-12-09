resource "azurerm_cosmosdb_sql_stored_procedure" "cosmosdb_sql_stored_procedures" {
  for_each = var.cosmosdb_sql_stored_procedures

  account_name        = each.value.account_name
  body                = each.value.body
  container_name      = each.value.container_name
  database_name       = each.value.database_name
  name                = each.value.name
  resource_group_name = each.value.resource_group_name

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

