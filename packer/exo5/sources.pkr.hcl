source "docker" "app" {
  image  = var.node_image
  commit = true
  run_command = [
    "-d", "-i", "-t",
    "-e", "PASSPHRASE=${var.passphrase}",
    "--entrypoint=/bin/sh",
    "{{.Image}}"
  ]
}