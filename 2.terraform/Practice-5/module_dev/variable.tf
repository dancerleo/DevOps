variable "env_name" {
  type          = string
  description   = "VPC"

  validation {
    condition = can(regex("^[a-zA-Z].*$", var.env_name))
    error_message = "Минимум один символ, начиначется с буквы"
  }
}

variable "env_zone" {
  type = string
  description = "Zone"

  validation {
    condition = contains(["ru-central1-a", "ru-central1-d"], var.env_zone)
    error_message = "Допустимые значения: ru-central1-a, ru-central1-d"
  }
}

variable "env_v4_cidr" {
  type = list(string)
  description = "Список IPv4 для подсети"
  validation {
    condition = length(var.env_v4_cidr) > 0 && alltrue([
      for cidr in var.env_v4_cidr : can(cidrhost(cidr, 0))
    ])
    error_message = "Список подсетей не должен быть пустым и соответствовать маске подсети"
  }
  
}

# variable "labels" {
#   description = "for dynamic block 'labels' "
#   type        = map(string)
#   default = {}
# }
