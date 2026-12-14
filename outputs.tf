output "namespace" {
  value = kubernetes_namespace_v1.lab.metadata[0].name
}

output "test_command" {
  value = "kubectl port-forward svc/web -n ${var.namespace} 8085:80"
}