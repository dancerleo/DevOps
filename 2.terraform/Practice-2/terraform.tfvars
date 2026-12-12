vms_resources = {
  "web" = {
    core          = 2
    memory        = 1
    core_fraction = 20
    zone          = "ru-central1-a"
    platform_id   = "standard-v3"
    preemptible   = true
    network_nat   = true
  },
  "db" = {
    core          = 2
    memory        = 2
    core_fraction = 20
    zone          = "ru-central1-d"
    platform_id   = "standard-v3"
    preemptible   = true
    network_nat   = true
  }
}

metadata = {
  serial-port-enable = 1
  ssh-keys = "***"
}