provider "kubernetes" {
  config_path = "/etc/rancher/k3s/k3s.yaml"
}

resource "kubernetes_namespace_v1" "lab" {
  metadata {
    name = var.namespace
  }
}

resource "kubernetes_deployment_v1" "web" {
  metadata {
    name      = "web"
    namespace = kubernetes_namespace_v1.lab.metadata[0].name
  }

  spec {
    replicas = var.replicas

    selector {
      match_labels = { app = "web" }
    }

    template {
      metadata {
        labels = { app = "web" }
      }

      spec {
        container {
          name  = "web"
          image = var.image

          port {
            container_port = var.container_port
          }

          resources {
            requests = { cpu = "50m", memory = "64Mi" }
            limits   = { cpu = "200m", memory = "128Mi" }
          }
        }
      }
    }
  }
}

resource "kubernetes_service_v1" "web" {
  metadata {
    name      = "web"
    namespace = kubernetes_namespace_v1.lab.metadata[0].name
  }

  spec {
    selector = { app = "web" }

    port {
      port        = 80
      target_port = var.container_port
    }
  }
}