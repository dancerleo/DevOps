vms_resources = {
  "web" = {
    core          = 2
    memory        = 1
    core_fraction = 20
    zone          = "ru-central1-a"
    platform_id   = "standard-v3"
    preemptible   = true
    network_nat   = true
  }
  "db" = {
    core          = 2
    memory        = 1
    core_fraction = 20
    zone          = "ru-central1-a"
    platform_id   = "standard-v3"
    preemptible   = true
    network_nat   = true
  }
  "storage" = {
    core          = 2
    memory        = 1
    core_fraction = 20
    zone          = "ru-central1-a"
    platform_id   = "standard-v3"
    preemptible   = true
    network_nat   = true
  }
}

vm_db = [
    {
      cpu = 4
      disk_volume = 15
      ram = 4
      vm_name = "main"
    },
    {
      cpu = 2
      disk_volume = 10
      ram = 2
      vm_name = "replica"
    }
]