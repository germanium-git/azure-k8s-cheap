data "azurerm_subscription" "current" {}


resource "azurerm_consumption_budget_subscription" "this" {
  for_each          = var.budget_group_config
  name              = each.key
  subscription_id   = data.azurerm_subscription.current.id

  amount     = each.value.amount
  time_grain = each.value.time_grain

  time_period {
    start_date = each.value.time_period.start_date
    end_date   = each.value.time_period.end_date
  }

  dynamic "filter" {
    for_each = each.value.filter != null ? [each.value.filter] : []
    content {
      # Conditional block for dimension
      dynamic "dimension" {
        for_each = filter.value.dimension != null ? [filter.value.dimension] : []
        content {
          name   = dimension.value.name
          values = dimension.value.values
        }
      }
      # Conditional block for tag
      dynamic "tag" {
        for_each = filter.value.tag != null ? [filter.value.tag] : []
        content {
          name   = tag.value.name
          values = tag.value.values
        }
      }
    }
  }

  dynamic "notification" {
    for_each = each.value.notification
    content {
      enabled        = notification.value.enabled
      threshold      = notification.value.threshold
      operator       = notification.value.operator
      threshold_type = notification.value.threshold_type
      contact_emails = notification.value.contact_emails
      contact_groups = notification.value.contact_groups
      contact_roles  = notification.value.contact_roles
    }
  }
}
