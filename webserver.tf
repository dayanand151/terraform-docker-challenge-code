resource "docker_container" "php-httpd" {
  name  = "webserver"
  #image = "docker_image.php-httpd-image.image_id"
  image = "aa67a9c9814f"
  hostname = "php-httpd"

  networks_advanced {
  name = docker_network.private_network.name
}

  ports {
    internal    = 80     # container port
    external    = 80   # host port
    ip          = "0.0.0.0"
}

labels {
  label = "challenge"
  value = "second"
}

volumes {
  host_path = "/root/code/terraform-challenges/challenge2/lamp_stack/website_content/"
  container_path = "/var/www/html"

}

}
