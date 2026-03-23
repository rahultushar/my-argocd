provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_kubernetes_cluster" "aks" {
  name                = var.cluster_name
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  dns_prefix          = "aks-ci"
  
  sku_tier = "Free"

  default_node_pool {
    name       = "default"
    node_count = 1 # Keep at 1 to stay under vCPU quotas
    vm_size    = var.vm_size
  }

  identity {
    type = "SystemAssigned"
  }
}