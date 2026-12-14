resource "yandex_compute_instance" "db" {
  for_each = { for vm in var.vm_db : vm.vm_name => vm}
  name        = each.value.vm_name
  hostname    = each.value.vm_name
  zone        = var.vms_resources["db"].zone
  platform_id = var.vms_resources["db"].platform_id
  resources {
    cores         = each.value.cpu
    memory        = each.value.ram
    core_fraction = var.vms_resources["db"].core_fraction
  }
  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.image_id
      size = each.value.disk_volume
    }
  }
  scheduling_policy {
    preemptible = var.vms_resources["db"].preemptible
  }
  network_interface {
    subnet_id = yandex_vpc_subnet.develop.id
    nat       = var.vms_resources["db"].network_nat
    security_group_ids = [yandex_vpc_security_group.example.id]
  }

  metadata = {
    serial-port-enable = var.metadata.serial-port-enable
    ssh-keys           = "ubuntu:${local.ssh_key}"
  }

}