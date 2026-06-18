source "docker" "ubuntu" {
  image  = var.ubuntu_image
  commit = true
}

source "docker" "alpine" {
  image  = var.alpine_image
  commit = true
}