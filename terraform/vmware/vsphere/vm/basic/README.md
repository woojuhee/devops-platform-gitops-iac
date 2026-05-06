# VMware vSphere VM Template

이 디렉토리는 vSphere 환경에서 기존 템플릿을 clone하여 VM 1대를 배포하기 위한 최소 Terraform 템플릿입니다.

## What This Template Shows

- 온프레미스 가상화 인프라도 Terraform으로 관리할 수 있다는 점
- Datacenter, cluster, datastore, network, template 조회 후 VM을 생성하는 vSphere 패턴
- 퍼블릭 클라우드뿐 아니라 하이브리드/온프레미스 운영 감각

## What It Creates

- vSphere template clone 기반 virtual machine 1대

## Prerequisites

- vCenter 접근 정보
- 대상 Datacenter, Cluster, Datastore, Network, Template 이름
- Terraform 설치

## Quick Start

```bash
cd terraform/vmware/vsphere/vm/basic
cp terraform.tfvars.example terraform.tfvars
make init
make plan
make apply
```

## Notes

- 이 템플릿은 기존 VM template이 준비되어 있다는 전제에서 동작합니다.
- 일반적으로 Linux cloud-init 또는 vSphere guest customization과 함께 사용하는 편이 자연스럽습니다.

## Why It Matters For DevOps

vSphere 예제는 퍼블릭 클라우드만이 아니라 사내 가상화 환경도 코드로 운영할 수 있다는 점을 보여줍니다.
채용 관점에서는 하이브리드 인프라 환경을 이해하고 있다는 신호로 읽힐 수 있습니다.
