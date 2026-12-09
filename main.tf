resource "azurerm_ip_group" "ip_groups" {
  for_each = var.ip_groups

  location            = each.value.location
  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  cidrs               = each.value.cidrs
  tags                = each.value.tags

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

