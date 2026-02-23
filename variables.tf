variable "vm_name" {
  description = "Nom de la VM (format vm-iac-PRE NOM)"
  type        = string
}

variable "target_node" {
  description = "Nœud Proxmox cible"
  type        = string
  default     = "pve"  # Adapte si différent
}

variable "template_name" {
  description = "Nom exact du template"
  type        = string
  default     = "Ubun-Template"
}

variable "cores" {
  description = "Nombre de CPU"
  type        = number
  default     = 2
}

variable "memory" {
  description = "RAM en MB"
  type        = number
  default     = 2048
}

variable "disk_size" {
  description = "Taille disque en GB"
  type        = string
  default     = "30G"
}
