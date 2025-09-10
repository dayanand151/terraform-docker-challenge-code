resource "docker_image" "mariadb-image" {
  name = "mariadb:challenge"
  build {
    path = "${path.cwd}/lamp_stack/custom_db"
    #tag     = ["mariadb:challenge"]
    label = {
      challenge : "second"
    }
  }
}
