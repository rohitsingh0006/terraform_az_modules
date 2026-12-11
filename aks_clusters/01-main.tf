resource "azurerm_kubernetes_cluster" "aks_cluster" {

  for_each = var.aks_clusters

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  dns_prefix          = each.value.dns_prefix
  kubernetes_version  = data.azurerm_kubernetes_service_versions.current[each.key].latest_version

  node_resource_group = each.value.node_resource_group

  default_node_pool {
    name                 = each.value.default_node_pool.name
    vm_size              = each.value.default_node_pool.vm_size
    orchestrator_version = each.value.default_node_pool.orchestrator_version
    zones                = each.value.default_node_pool.zones

    auto_scaling_enabled = each.value.default_node_pool.auto_scaling_enabled
    max_count            = each.value.default_node_pool.max_count
    min_count            = each.value.default_node_pool.min_count

    os_disk_size_gb = each.value.default_node_pool.os_disk_size_gb
    type            = each.value.default_node_pool.type

    node_labels = each.value.default_node_pool.node_labels
  }

  tags = each.value.tags
  identity {
    type = each.value.identity.type
    identity_ids = try(
      each.value.identity.identity_ids,null
    )
  }
}
