terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
      version = "~> 0.272.0"
    }
  }
  required_version = ">=1.8.4"
}

# locals {
#   labels = length(keys(var.labels)) >0 ? var.labels: {
#     "env"=var.env_name
#     "project"="undefined"

#   }
# }

resource "yandex_vpc_network" "vpc" {
  name = var.env_name
}

resource "yandex_vpc_subnet" "subnet" {
  name           = "${var.env_name}-${var.env_zone}"
  zone           = var.env_zone
  network_id     = yandex_vpc_network.vpc.id
  v4_cidr_blocks = var.env_v4_cidr
}