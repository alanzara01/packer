build {
  name    = "ci-cd-app"
  sources = ["source.docker.app"]

  provisioner "file" {
    source      = "C:/packer/app/"
    destination = "/app"
  }

  provisioner "shell" {
    inline = [
      "cd /app",
      "npm install",
      "echo 'Application installee avec succes'"
    ]
  }

  post-processor "docker-tag" {
    repository = var.app_tag
    tags       = ["latest"]
  }
}