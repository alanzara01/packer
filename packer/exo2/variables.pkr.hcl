variable "ubuntu_focal_image" {
  type        = string
  default     = "ubuntu:focal"
  description = "Nom de l'image Docker Ubuntu Focal"
}

variable "example_content" {
  type        = string
  default     = "exemple de contenu"
  description = "Contenu a ecrire dans le fichier example.txt"
}

variable "tags" {
  type        = list(string)
  default     = ["latest", "v1.0"]
  description = "Tags appliques aux images generees"
}