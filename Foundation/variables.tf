//Variables globales du  projet 
variable "environment" {
  type        = string
  description = "dev/test/prod"
  default     = "dev"
}

variable "project_id" {
  type        = string
  description = "Project ID Scaleway"
  default     = null
}

//Configuration Zone Scaleway
variable "region" {
  type    = string
  default = "fr-par"
}

variable "zone" {
  type    = string
  default = "fr-par-1"
}

//Configuration DNS

variable "dns_domain" {
  type    = string
  default = "kiowy.net"
}

variable "dns_subdomain" {
  type    = string
  default = "validation"
}