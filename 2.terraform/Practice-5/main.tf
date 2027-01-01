#создаем облачную сеть
# resource "yandex_vpc_network" "develop" {
#   name = "develop"
# }

#Создаём облачную сеть и подсеть
module "vpc_subnet" {
  source = "./module_dev/"
  env_name = "develop"
  env_zone = "ru-central1-a"
  env_v4_cidr = [ "10.0.1.0/24" ]
}

# #создаем подсеть
# resource "yandex_vpc_subnet" "develop_a" {
#   name           = "develop-ru-central1-a"
#   zone           = "ru-central1-a"
#   network_id     = yandex_vpc_network.develop.id
#   v4_cidr_blocks = ["10.0.1.0/24"]
# }

# resource "yandex_vpc_subnet" "develop_d" {
#   name           = "develop-ru-central1-d"
#   zone           = "ru-central1-d"
#   network_id     = yandex_vpc_network.develop.id
#   v4_cidr_blocks = ["10.0.2.0/24"]
# }


module "marketing_vm" {
  source         = "git::https://github.com/udjin10/yandex_compute_instance.git?ref=0f41ce711a18cd1a0cb037f21ab3c4acc9257c8"
  env_name       = "develop" 
  network_id     = module.vpc_subnet.vpc_id
  subnet_zones   = ["ru-central1-a"]
  subnet_ids     = [module.vpc_subnet.subnet_id]
  instance_name  = "webs"
  instance_count = 2
  image_family   = "ubuntu-2004-lts"
  public_ip      = true
  instance_core_fraction = 20
  preemptible = true

  labels = { 
    project = "marketing"
  }

  metadata = {
    user-data          = data.template_file.cloudinit.rendered #Для демонстрации №3
    serial-port-enable = 1
    ssh-keys           = "ubuntu:${local.ssh_key}"
  }

}

module "analytics_vm" {
  source         = "git::https://github.com/udjin10/yandex_compute_instance.git?ref=0f41ce711a18cd1a0cb037f21ab3c4acc9257c8"
  env_name       = "stage"
  network_id     = module.vpc_subnet.vpc_id
  subnet_zones   = ["ru-central1-a"]
  subnet_ids     = [module.vpc_subnet.subnet_id]
  instance_name  = "web-stage"
  instance_count = 1
  image_family   = "ubuntu-2004-lts"
  public_ip      = true
  instance_core_fraction = 20
  preemptible = true

  metadata = {
    user-data          = data.template_file.cloudinit.rendered #Для демонстрации №3
    serial-port-enable = 1
    ssh-keys           = "ubuntu:${local.ssh_key}"
  }

  labels = {
    project = "analytics"
  }

}

#Пример передачи cloud-config в ВМ для демонстрации №3
data "template_file" "cloudinit" {
  template = file("./cloud-init.yml")
  vars = {
    vms_ssh_root_key = var.vms_ssh_root_key
  }
}