module "budget" {
  source = "./modules/budget"

  budget_group_config = {
    nemehpet_k8s = {
      amount     = 2
      time_grain = "Monthly"

      filter = {
        dimension = {
          name = "ResourceGroupName"
          values = [
            azurerm_resource_group.main.name,
          ]
        }
      }

      notification = {
        alert1 = {
          enabled        = true
          threshold      = 50
          operator       = "GreaterThan"
          threshold_type = "Actual"
          contact_emails = ["petr.nemec@tietoevry.com"]
        }
      }

      time_period = {
        start_date = "2025-05-01T00:00:00Z"
        end_date   = "2030-05-01T00:00:00Z"
      }
    }
  }
}
