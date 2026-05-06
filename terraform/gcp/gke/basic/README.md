# GCP GKE Template

이 디렉토리는 Google Kubernetes Engine(GKE) 클러스터를 빠르게 배포하기 위한 최소 Terraform 템플릿입니다.

## What This Template Shows

- 관리형 Kubernetes 클러스터를 GCP에 배포하는 기본 패턴
- VPC, subnet, GKE cluster, node pool을 분리해 관리하는 방식
- 멀티클라우드 관점에서 Azure AKS와 비교 가능한 Kubernetes provisioning 예제

## What It Creates

- Custom VPC
- Subnet
- GKE cluster
- Separately managed node pool
- Optional control plane authorized networks

## Prerequisites

- Google Cloud CLI 로그인: `gcloud auth application-default login`
- 대상 프로젝트 선택: `gcloud config set project <project-id>`
- Kubernetes Engine API / Compute Engine API 사용 가능 권한
- Terraform 설치

## Files

```text
basic/
├── Makefile
├── main.tf
├── outputs.tf
├── terraform.tfvars.example
├── variables.tf
└── versions.tf
```

## Quick Start

```bash
cd terraform/gcp/gke/basic
cp terraform.tfvars.example terraform.tfvars
make init
make plan
make apply
```

적용 후 `terraform output gke_get_credentials` 값을 실행하면 `kubectl`에서 클러스터를 사용할 수 있습니다.

## Control Plane Access Example

GKE API endpoint 접근을 제한하고 싶다면 `terraform.tfvars`에서 CIDR을 지정할 수 있습니다.

```hcl
master_authorized_networks = [
  {
    cidr_block   = "203.0.113.10/32"
    display_name = "office"
  }
]
```

## Why It Matters For DevOps

이 템플릿은 특정 클라우드 한 곳에만 익숙한 구성이 아니라, 멀티클라우드에서도 Kubernetes 기반 플랫폼을 코드로 다룰 수 있음을 보여줍니다.
채용 관점에서는 AKS와 GKE를 모두 다룬 IaC 포트폴리오로 읽히는 장점이 있습니다.
