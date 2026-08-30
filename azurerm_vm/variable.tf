variable "vertual_machine" {
  type = map(object({
    name           = string
    name_nic       = string
    rg             = string
    location       = string
    size           = string
    admin_username = string
    admin_password = string

    # Ye 3 attributes missing the:
    name_subnet = string
    vnet_name   = string
    name_pip    = string
  }))
}