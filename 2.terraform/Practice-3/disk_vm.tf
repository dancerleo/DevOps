resource "yandex_compute_disk" "storage_disk" {
  count         = 3
  name          = "storage-${count.index}"
  size          = 1
  type          = "network-hdd"
  zone          = var.default_zone
}

resource "yandex_compute_instance" "storage" {
  depends_on = [ yandex_compute_disk.storage_disk ]
  name        = "storage"
  hostname    = "storage"
  zone        = var.vms_resources["storage"].zone
  platform_id = var.vms_resources["storage"].platform_id
  resources {
    cores         = var.vms_resources["storage"].core
    memory        = var.vms_resources["storage"].memory
    core_fraction = var.vms_resources["storage"].core_fraction
  }
  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.image_id
    }
  }
  dynamic "secondary_disk" {
    for_each = yandex_compute_disk.storage_disk
    content {
      disk_id = secondary_disk.value.id
    }
  }
  scheduling_policy {
    preemptible = var.vms_resources["storage"].preemptible
  }
  network_interface {
    subnet_id = yandex_vpc_subnet.develop.id
    nat       = var.vms_resources["storage"].network_nat
    security_group_ids = [yandex_vpc_security_group.example.id]
  }

  metadata = {
    serial-port-enable = var.metadata.serial-port-enable
    ssh-keys           = "ubuntu:${local.ssh_key}"
  }

}