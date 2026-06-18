build {
  name    = "learn-packer"
  sources = ["source.docker.ubuntu-focal"]

  provisioner "file" {
    content     = var.example_content
    destination = "/example.txt"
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