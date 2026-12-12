### vm vars for web


variable "vpc_name_a" {
  type        = string
  default     = "develop-a"
  description = "VPC subnet name"
}

variable "default_cidr_a" {
  type        = list(string)
  default     = ["10.0.1.0/24"]
  description = "https://cloud.yandex.ru/docs/vpc/operations/subnet-create"
}


variable "vm_web_name" {
  type        = string
  description = "Name VM"
  default     = "netology-develop-platform-web"
}

/*
variable "vm_web_core" {
  type = number
  description = "VM core"
  default = 2
}

variable "vm_web_memory" {
  type = number
  description = "VM memory"
  default = 1
}

variable "vm_web_core_fraction" {
  type = number
  description = "VM core fraction"
  default = 20
}

variable "vm_web_zone" {
  type = string
  description = "VM zone"
  default = "ru-central1-a"
}


variable "vm_web_platform_id" {
  type = string
  description = "VM platform id"
  default = "standard-v3"
}

variable "vm_web_preemptible" {
  type = bool
  description = "VM core preemptible"
  default = true
}

variable "vm_web_network_nat" {
  type = bool
  description = "VM network nat"
  default = true
}
*/


### vm vars fo db

variable "vpc_name_d" {
  type        = string
  default     = "develop-d"
  description = "VPC subnet name"
}

variable "default_cidr_d" {
  type        = list(string)
  default     = ["10.0.2.0/24"]
  description = "https://cloud.yandex.ru/docs/vpc/operations/subnet-create"
}


variable "vm_db_name" {
  type        = string
  description = "Name VM"
  default     = "netology-develop-platform-db"
}

/*
variable "vm_db_core" {
  type = number
  description = "VM core"
  default = 2
}

variable "vm_db_memory" {
  type = number
  description = "VM memory"
  default = 2
}

variable "vm_db_core_fraction" {
  type = number
  description = "VM core fraction"
  default = 20
}

variable "vm_db_zone" {
  type = string
  description = "VM zone"
  default = "ru-central1-d"
}


variable "vm_db_platform_id" {
  type = string
  description = "VM platform id"
  default = "standard-v3"
}

variable "vm_db_preemptible" {
  type = bool
  description = "VM core preemptible"
  default = true
}

variable "vm_db_network_nat" {
  type = bool
  description = "VM network nat"
  default = true
}
*/
