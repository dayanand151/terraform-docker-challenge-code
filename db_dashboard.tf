resource "docker_container" "phpmyadmin" {
  name  = "db_dashboard"
  image = "phpmyadmin/phpmyadmin"
  hostname = "phpmyadmin"

  networks_advanced {
  name = docker_network.private_network.name
}

  ports {
    internal    = 80     # container port
    external    = 8081   # host port
    ip          = "0.0.0.0"
}

labels {
  label = "challenge"
  value = "second"
}

#links = ["db:db"]

links = ["${docker_container.mariadb.name}:db"]

depends_on = [
    docker_container.mariadb
  ]

}
