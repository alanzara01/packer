variable "ubuntu_image" {
  type        = string
  default     = "ubuntu:22.04"
  description = "Image Docker Ubuntu 22.04"
}

variable "alpine_image" {
  type        = string
  default     = "alpine:3.19"
  description = "Image Docker Alpine 3.19"
}

variable "ubuntu_tag" {
  type        = string
  default     = "multi-os-ubuntu"
  description = "Tag de l'image Ubuntu"
}

variable "alpine_tag" {
  type        = string
  default     = "multi-os-alpine"
  description = "Tag de l'image Alpine"
}