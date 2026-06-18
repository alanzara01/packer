build {
  name    = "ubuntu-build"
  sources = ["source.docker.ubuntu"]

  provisioner "shell" {
    inline = [
      "apt-get update -y",
      "apt-get install -y curl wget",
      "echo 'Systeme : Ubuntu 22.04' > /system-info.txt",
      "echo 'Outils : curl, wget' >> /system-info.txt",
      "echo 'Build : Packer' >> /system-info.txt"
    ]
  }

  provisioner "file" {
    source      = "show-info.sh"
    destination = "/show-info.sh"
  }

  provisioner "shell" {
    inline = ["chmod +x /show-info.sh"]
  }

  post-processor "docker-tag" {
    repository = var.ubuntu_tag
    tags       = ["latest"]
  }
}

build {
  name    = "alpine-build"
  sources = ["source.docker.alpine"]

  provisioner "shell" {
    inline = [
      "apk update",
      "apk add curl wget",
      "echo 'Systeme : Alpine 3.19' > /system-info.txt",
      "echo 'Outils : curl, wget' >> /system-info.txt",
      "echo 'Build : Packer' >> /system-info.txt"
    ]
  }

  provisioner "file" {
    source      = "show-info.sh"
    destination = "/show-info.sh"
  }

  provisioner "shell" {
    inline = ["chmod +x /show-info.sh"]
  }

  post-processor "docker-tag" {
    repository = var.alpine_tag
    tags       = ["latest"]
  }
}