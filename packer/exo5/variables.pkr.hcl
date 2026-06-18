variable "node_image" {
  type        = string
  default     = "node:18-alpine"
  description = "Image Docker Node.js de base"
}

variable "app_tag" {
  type        = string
  default     = "ci-cd-app"
  description = "Tag de l'image finale"
}

variable "passphrase" {
  type        = string
  default     = "mysecretphrase"
  description = "Valeur de la variable d'environnement PASSPHRASE"
}