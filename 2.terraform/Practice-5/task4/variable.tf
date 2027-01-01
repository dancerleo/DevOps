variable "ip_address" {
  type        = string
  description = "ip-адрес"
  default     = "192.168.0.1"

  validation {
    condition     = can(cidrhost("${var.ip_address}/32", 0))
    error_message = "Должен быть IPv4"
  }
}

variable "ip_addresses" {
  type        = list(string)
  description = "список ip-адресов"
  default     = ["192.168.0.1", "1.1.1.1", "1270.0.0.1"]

  validation {
    condition     = alltrue([for ip in var.ip_addresses : can(cidrhost("${ip}/32", 0))])
    error_message = "Всё должно быть IPv4"
  }
}
