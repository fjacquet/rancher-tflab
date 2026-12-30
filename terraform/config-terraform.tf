terraform {
  backend "remote" {
    organization = "fjacquet"

    workspaces {
      name = "rancher-tflab"
    }
  }
  required_providers {
    helm = {
      source  = "hashicorp/helm"
      version = "1.3.2"
    }
    k8s = {
      source  = "banzaicloud/k8s"
      version = "0.9.1"
    }
    local = {
      source  = "hashicorp/local"
      version = "2.9.1"
    }
    rancher2 = {
      source  = "rancher/rancher2"
      version = "1.10.6"
    }
    rke = {
      source  = "rancher/rke"
      version = "1.7.5"
    }
  }
  required_version = ">= 0.13"
}
