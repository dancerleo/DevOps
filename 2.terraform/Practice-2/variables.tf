###cloud vars


variable "cloud_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/cloud/get-id"
  default = "***"
}

variable "folder_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/folder/get-id"
  default = "***"
}

variable "default_zone" {
  type        = string
  default     = "ru-central1-a"
  description = "https://cloud.yandex.ru/docs/overview/concepts/geo-scope"
}

variable "default_cidr" {
  type        = list(string)
  default     = ["10.0.1.0/24"]
  description = "https://cloud.yandex.ru/docs/vpc/operations/subnet-create"
}


variable "vpc_name" {
  type        = string
  default     = "develop"
  description = "VPC network"
}


variable "vm_image_family" {
  type = string
  description = "VM image family"
  default = "ubuntu-2004-lts"
}

###ssh vars
/*
variable "vms_ssh_root_key" {
  type        = string
  default     = "***"
  description = "ssh-keygen -t ed25519"
}
*/

### vars for name VM
variable "env" {
  type = string
  description = "Environment"
  default = "develop"
}

variable "project" {
  type = string
  description = "VM project"
  default = "netology"
}

variable "vms_resources" {
    description = "Settings VM"
    type = map(object({
      core          = number
      memory        = number
      core_fraction = string
      zone          = string
      platform_id   = string
      preemptible   = bool
      network_nat   = bool
    }))
}

variable "metadata" {
  type = object({
    serial-port-enable = number
    ssh-keys           = string
  })
  description = "Settings connect"
}