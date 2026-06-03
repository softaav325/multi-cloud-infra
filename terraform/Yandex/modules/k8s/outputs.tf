output "cluster_id" {
  description = "The ID of the Yandex Kubernetes cluster"
  value       = yandex_kubernetes_cluster.this.id
}

output "cluster_name" {
  description = "The name of the Yandex Kubernetes cluster"
  value       = yandex_kubernetes_cluster.this.name
}
