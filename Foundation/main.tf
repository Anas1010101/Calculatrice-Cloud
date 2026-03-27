
//Variables locales

locals {
  prefix = var.environment
}


resource "scaleway_vpc_private_network" "pn" {
  name = "${local.prefix}-pn"
}


//Cluster Kubernetes avec 3 nœuds

resource "scaleway_k8s_cluster" "cluster" {
  name                        = "${local.prefix}-cluster"
  version                     = "1.32.3"
  cni                         = "cilium"
  private_network_id          = scaleway_vpc_private_network.pn.id
  delete_additional_resources = false
}

resource "scaleway_k8s_pool" "pool" {
  cluster_id  = scaleway_k8s_cluster.cluster.id
  name        = "${local.prefix}-pool"
  node_type   = "DEV1-M"
  size        = 3
  min_size    = 3
  max_size    = 3
  autoscaling = false
  autohealing = true
}


//Registre de conteneur

resource "scaleway_registry_namespace" "registry" {
  name        = "${local.prefix}-registry"
  description = "Container registry for ${var.environment}"
  is_public   = false
}


//Base de données PostgreSQL

resource "scaleway_rdb_instance" "db" {
  name           = "${local.prefix}-db"
  engine         = "PostgreSQL-15"
  node_type      = "DB-DEV-S"
  is_ha_cluster  = false
}

resource "scaleway_rdb_database" "database" {
  instance_id = scaleway_rdb_instance.db.id
  name        = "${local.prefix}-database"
}


//Bucket de stockage

resource "scaleway_object_bucket" "bucket" {
  name = "${local.prefix}-bucket-kiowy"
}


//LoadBalancer

resource "scaleway_lb_ip" "lb_ip" {
  zone = var.zone
}

resource "scaleway_lb" "lb" {
  ip_ids = [scaleway_lb_ip.lb_ip.id]
  zone   = var.zone
  type   = "LB-S"
  name   = "${local.prefix}-lb"
}


//DNS

resource "scaleway_domain_zone" "zone" {
  domain    = var.dns_domain
  subdomain = var.dns_subdomain
}

resource "scaleway_domain_record" "validation_record" {
  dns_zone = "${var.dns_subdomain}.${var.dns_domain}"
  name     = "@"
  type     = "A"
  data     = scaleway_lb_ip.lb_ip.ip_address
  ttl      = 3600
}