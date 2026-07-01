variable "budget_group_config" {
  type = map(object({
    amount         = number
    time_grain     = string
    filter = optional(object({
      dimension = optional(object({
        name   = string
        values = set(string)
        }
      ))
      tag = optional(object({
        name   = string
        values = set(string)
      }))
    }))
    notification = map(object({
      enabled        = bool
      threshold      = number
      operator       = string
      threshold_type = string
      contact_emails = optional(set(string))
      contact_groups = optional(set(string))
      contact_roles  = optional(set(string))
    }))
    time_period = object({
      start_date = string
      end_date   = string
    })
  }))
}
