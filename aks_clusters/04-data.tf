data "azurerm_kubernetes_service_versions" "current" {
  for_each             = var.aks_clusters
  location                 = each.value.location
  include_preview  = false #each.value.include_preview
}
