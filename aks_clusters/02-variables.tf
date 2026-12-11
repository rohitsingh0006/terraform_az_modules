variable "aks_clusters" {
  description = "Map of AKS cluster configurations"

  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    dns_prefix          = string
#    kubernetes_version  = string
    node_resource_group = string

    tags = map(string)
    identity = object({
      type         = string
      identity_ids = optional(list(string))
    })

    default_node_pool = object({
      name                  = string
      vm_size               = string
      orchestrator_version  = string
      zones                 = optional(list(string))
      auto_scaling_enabled  = bool
      max_count             = number
      min_count             = number
      os_disk_size_gb       = number
      type                  = string

      node_labels = map(string)
    })
  }))
}
