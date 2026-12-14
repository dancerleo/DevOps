output "vm_info" {
  description = "Информация о ВМ"
  value = [
    for vm in concat( yandex_compute_instance.web, values(yandex_compute_instance.db), [yandex_compute_instance.storage]) : {
        name        = vm.name
        fqdn        = vm.fqdn
        id          = vm.id
    }
  ]
}