output "aks_name" {
  value = azurerm_kubernetes_cluster.aks.name
}

output "aks_dns_name" {
  value = azurerm_kubernetes_cluster.aks.fqdn
}

output "aks_id" {
  value = azurerm_kubernetes_cluster.aks.id
}

output "node_count" {
  value = azurerm_kubernetes_cluster.aks.default_node_pool[0].node_count
}

output "vm_size" {
  value = azurerm_kubernetes_cluster.aks.default_node_pool[0].vm_size
}