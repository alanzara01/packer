build {
  name    = "learn-packer"
  sources = ["source.docker.ubuntu-focal"]

  provisioner "file" {
    content     = var.example_content
    destination = "/example.txt"
  }

  provisioner "file" {
    source      = "welcome.txt"
    destination = "/home/welcome.txt"
  }

  provisioner "shell" {
    inline = ["ls /home/"]
  }

  post-processor "docker-tag" {
    repository = "mon-image"
    tags       = var.tags
  }

  post-processor "manifest" {
    output     = "manifest.json"
    strip_path = true
  }
}