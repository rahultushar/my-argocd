variable "resource_group_name" {
  default = "AKS-CentralIndia-RG"
}

variable "location" {
  default = "centralindia" 
}

variable "cluster_name" {
  default = "india-aks-cluster"
}

variable "vm_size" {
  default = "Standard_B2s" # Reliable for K8s control plane + Argo CD
}