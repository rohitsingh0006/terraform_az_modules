output "aks-cluster-id" {
  value = {
    for key, aks-cluster in azurerm_kubernetes_cluster.aks_cluster : key => aks-cluster.id
  }
}
