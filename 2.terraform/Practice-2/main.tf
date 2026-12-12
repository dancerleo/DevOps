resource "yandex_vpc_network" "develop" {
  name = var.vpc_name
}
resource "yandex_vpc_subnet" "develop-a" {
  name           = var.vpc_name_a
  zone           = var.vms_resources["web"].zone
  network_id     = yandex_vpc_network.develop.id
  v4_cidr_blocks = var.default_cidr_a
}
resource "yandex_vpc_subnet" "develop-d" {
  name           = var.vpc_name_d
  zone           = var.vms_resources["db"].zone
  network_id     = yandex_vpc_network.develop.id
  v4_cidr_blocks = var.default_cidr_d
}


data "yandex_compute_image" "ubuntu" {
  family = var.vm_image_family
}


resource "yandex_compute_instance" "platform" {
  name        = local.vm_web_name
  zone        = var.vms_resources["web"].zone
  platform_id = var.vms_resources["web"].platform_id
  resources {
    cores         = var.vms_resources["web"].core
    memory        = var.vms_resources["web"].memory
    core_fraction = var.vms_resources["web"].core_fraction
  }
  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.image_id
    }
  }
  scheduling_policy {
    preemptible = var.vms_resources["web"].preemptible
  }
  network_interface {
    subnet_id = yandex_vpc_subnet.develop-a.id
    nat       = var.vms_resources["web"].network_nat
  }

  metadata = {
    serial-port-enable = var.metadata.serial-port-enable
    ssh-keys           = "ubuntu:${var.metadata.ssh-keys}"
  }

}


resource "yandex_compute_instance" "platform_db" {
  name        = local.vm_db_name
  zone        = var.vms_resources["db"].zone
  platform_id = var.vms_resources["db"].platform_id
  resources {
    cores         = var.vms_resources["db"].core
    memory        = var.vms_resources["db"].memory
    core_fraction = var.vms_resources["db"].core_fraction
  }
  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.image_id
    }
  }
  scheduling_policy {
    preemptible = var.vms_resources["db"].preemptible
  }
  network_interface {
    subnet_id = yandex_vpc_subnet.develop-d.id
    nat       = var.vms_resources["db"].network_nat
  }

  metadata = {
    serial-port-enable = var.metadata.serial-port-enable
    ssh-keys           = "ubuntu:${var.metadata.ssh-keys}"
  }

}