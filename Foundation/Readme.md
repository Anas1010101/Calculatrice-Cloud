Terraform will perform the following actions:

  # scaleway_domain_record.validation_record will be created
  + resource "scaleway_domain_record" "validation_record" {
      + data       = (known after apply)
      + dns_zone   = "validation.kiowy.net"
      + fqdn       = (known after apply)
      + id         = (known after apply)
      + priority   = (known after apply)
      + project_id = (known after apply)
      + root_zone  = (known after apply)
      + ttl        = 3600
      + type       = "A"
    }

  # scaleway_domain_zone.zone will be created
  + resource "scaleway_domain_zone" "zone" {
      + domain     = "kiowy.net"
      + id         = (known after apply)
      + message    = (known after apply)
      + ns         = (known after apply)
      + ns_default = (known after apply)
      + ns_master  = (known after apply)
      + project_id = (known after apply)
      + status     = (known after apply)
      + subdomain  = "validation"
      + updated_at = (known after apply)
    }

  # scaleway_k8s_cluster.cluster will be created
  + resource "scaleway_k8s_cluster" "cluster" {
      + apiserver_url               = (known after apply)
      + cni                         = "cilium"
      + created_at                  = (known after apply)
      + delete_additional_resources = false
      + id                          = (known after apply)
      + kubeconfig                  = (sensitive value)
      + name                        = "validation-cluster"
      + organization_id             = (known after apply)
      + pod_cidr                    = (known after apply)
      + private_network_id          = (known after apply)
      + project_id                  = (known after apply)
      + service_cidr                = (known after apply)
      + service_dns_ip              = (known after apply)
      + status                      = (known after apply)
      + type                        = (known after apply)
      + updated_at                  = (known after apply)
      + upgrade_available           = (known after apply)
      + version                     = "1.32.3"
      + wildcard_dns                = (known after apply)

      + auto_upgrade (known after apply)

      + autoscaler_config (known after apply)

      + open_id_connect_config (known after apply)
    }

  # scaleway_k8s_pool.pool will be created
  + resource "scaleway_k8s_pool" "pool" {
      + autohealing            = true
      + autoscaling            = false
      + cluster_id             = (known after apply)
      + container_runtime      = "containerd"
      + created_at             = (known after apply)
      + current_size           = (known after apply)
      + id                     = (known after apply)
      + max_size               = 3
      + min_size               = 3
      + name                   = "validation-pool"
      + node_type              = "DEV1-M"
      + nodes                  = (known after apply)
      + public_ip_disabled     = false
      + root_volume_size_in_gb = (known after apply)
      + root_volume_type       = (known after apply)
      + security_group_id      = (known after apply)
      + size                   = 3
      + status                 = (known after apply)
      + updated_at             = (known after apply)
      + version                = (known after apply)
      + wait_for_pool_ready    = true

      + upgrade_policy (known after apply)
    }

  # scaleway_lb.lb will be created
  + resource "scaleway_lb" "lb" {
      + external_private_networks = false
      + id                        = (known after apply)
      + ip_address                = (known after apply)
      + ip_id                     = (known after apply)
      + ip_ids                    = [
          + (known after apply),
        ]
      + ipv6_address              = (known after apply)
      + name                      = "validation-lb"
      + organization_id           = (known after apply)
      + private_ips               = (known after apply)
      + project_id                = (known after apply)
      + region                    = (known after apply)
      + ssl_compatibility_level   = "ssl_compatibility_level_intermediate"       
      + type                      = "LB-S"

      + private_network (known after apply)
    }

  # scaleway_lb_ip.lb_ip will be created
  + resource "scaleway_lb_ip" "lb_ip" {
      + id              = (known after apply)
      + ip_address      = (known after apply)
      + is_ipv6         = false
      + lb_id           = (known after apply)
      + organization_id = (known after apply)
      + project_id      = (known after apply)
      + region          = (known after apply)
      + reverse         = (known after apply)
    }

  # scaleway_object_bucket.bucket will be created
  + resource "scaleway_object_bucket" "bucket" {
      + acl                 = "private"
      + api_endpoint        = (known after apply)
      + endpoint            = (known after apply)
      + force_destroy       = false
      + id                  = (known after apply)
      + name                = "validation-bucket-kiowy"
      + object_lock_enabled = false
      + project_id          = (known after apply)

      + cors_rule (known after apply)

      + versioning (known after apply)
    }

  # scaleway_registry_namespace.registry will be created
  + resource "scaleway_registry_namespace" "registry" {
      + description     = "Container registry for validation"
      + endpoint        = (known after apply)
      + id              = (known after apply)
      + is_public       = false
      + name            = "validation-registry"
      + organization_id = (known after apply)
      + project_id      = (known after apply)
    }

  # scaleway_sdb_sql_database.database will be created
  + resource "scaleway_sdb_sql_database" "database" {
      + endpoint   = (known after apply)
      + id         = (known after apply)
      + max_cpu    = 8
      + min_cpu    = 0
      + name       = "validation-database"
      + project_id = (known after apply)
    }

  # scaleway_vpc_private_network.pn will be created
  + resource "scaleway_vpc_private_network" "pn" {
      + created_at                       = (known after apply)
      + enable_default_route_propagation = (known after apply)
      + id                               = (known after apply)
      + is_regional                      = (known after apply)
      + name                             = "validation-pn"
      + organization_id                  = (known after apply)
      + project_id                       = (known after apply)
      + updated_at                       = (known after apply)
      + vpc_id                           = (known after apply)
      + zone                             = (known after apply)

      + ipv4_subnet (known after apply)

      + ipv6_subnets (known after apply)
    }

Plan: 10 to add, 0 to change, 0 to destroy.