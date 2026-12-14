resource "local_file" "servers" {
  content = templatefile("./servers.tfpl",
    {
      web           = yandex_compute_instance.web
      db            = yandex_compute_instance.db
      storage       = [yandex_compute_instance.storage]
    }
  )
  filename = "./servers.cfg"
}
