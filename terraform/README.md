# Terraform Directory

이 디렉토리는 Infrastructure as Code 원칙에 따라 Terraform으로 클라우드 인프라 관련 작업을 코드화한 예제를 담고 있습니다.
핵심은 수동 작업을 줄이고, 동일한 구성을 반복 가능하게 관리하는 것입니다.

## Scope

현재는 Azure, AWS, GCP, VMware 기준의 Kubernetes 및 기본 인프라 예제를 포함하고 있습니다.

```text
terraform/
├── aws/
│   └── ec2/
│       └── basic/
├── azure/
│   ├── aks/
│   │   └── basic/
│   └── vm/
│       └── basic/
├── gcp/
│   └── gke/
│       └── basic/
└── vmware/
    └── vsphere/
        └── vm/
            └── basic/
```

## What This Directory Shows

- Terraform으로 리소스를 선언적으로 관리하는 방식
- 코드 변경과 실제 인프라 변경을 분리해서 검토하는 절차
- `plan`과 `apply` 중심의 안전한 변경 흐름
- GitOps 저장소 내에서 IaC까지 함께 관리하는 구조

## Standard Workflow

```text
terraform init
  -> terraform plan
  -> change review
  -> terraform apply
  -> state tracking
```

예제 디렉토리에서는 보통 다음 흐름으로 작업합니다.

```bash
cd terraform/azure/vm/basic
make init
make plan
make apply
```

## Current Example

### `azure/vm/basic`
- Azure Linux VM을 빠르게 띄우기 위한 최소 템플릿
- 네트워크, 공인 IP, NIC, NSG, SSH 키, Ubuntu VM까지 한 번에 구성

### `azure/aks/basic`
- Azure Kubernetes Service(AKS)용 최소 템플릿
- Resource Group, 기본 노드 풀, System Assigned Identity, kubeconfig 출력 포함

### `aws/ec2/basic`
- AWS EC2 기반 Linux VM 최소 템플릿
- VPC, subnet, internet gateway, security group, SSH key, EC2 instance 구성

### `gcp/gke/basic`
- Google Kubernetes Engine(GKE)용 최소 템플릿
- VPC, subnet, GKE cluster, separately managed node pool, control plane access restriction 예제 포함

### `vmware/vsphere/vm/basic`
- vSphere 템플릿 clone 기반 Linux VM 예제
- Datacenter, cluster, datastore, network, template를 조회해 VM을 생성하는 온프레미스 IaC 패턴

## Why This Matters For DevOps

이 디렉토리는 다음 역량을 보여줍니다.

- 인프라 작업의 선언적 관리
- 변경 전 검토 가능한 운영 절차 설계
- 수동 실행이 아닌 코드 기반 재현성 확보
- 플랫폼 운영 자산을 Git으로 추적하는 IaC 실무 감각
