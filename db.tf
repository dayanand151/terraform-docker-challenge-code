resource "docker_container" "mariadb" {
  name  = "db"
  #image = "docker_image.mariadb-image.image_id"
  image = "555d85344e58"
  hostname = "db"

  networks_advanced {
  name = docker_network.private_network.name
}

  ports {
    internal    = 3306     # container port
    external    = 3306   # host port
    ip          = "0.0.0.0"
}

labels {
  label = "challenge"
  value = "second"
}

env = [
    "MYSQL_ROOT_PASSWORD=1234",
    "MYSQL_DATABASE=simple-website"
  ]

volumes {
    volume_name    = docker_volume.mariadb_volume.name
    container_path = "/var/lib/mysql"
  }

}
