source "docker" "ubuntu-focal" {
  image  = var.ubuntu_focal_image
  commit = true
}