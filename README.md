# DevOps GitOps & IaC Portfolio

ArgoCD, Helm, Kustomize, Terraform 기반으로 Kubernetes 운영 환경을 선언적으로 관리한 DevOps 포트폴리오입니다.
이 저장소는 "Git을 기준으로 배포 상태를 관리하고, 운영 컴포넌트를 재현 가능하게 구성할 수 있는가"에 초점을 맞춥니다.

## Resume Summary

- GitOps 방식으로 Kubernetes 운영 구성 관리
- Helm + Kustomize 조합으로 환경별 배포 표준화
- ArgoCD, Jenkins, Keycloak, Prometheus, MariaDB, MinIO 등 운영 컴포넌트 구성
- Makefile 기반 공통 배포 인터페이스로 반복 작업 자동화
- Terraform으로 Azure/AWS/GCP 및 VMware 인프라 provisioning 템플릿 구성

## What This Repository Shows

이 포트폴리오는 다음 역량을 보여주기 위해 구성했습니다.

- Git을 Single Source of Truth로 두는 선언적 배포 방식
- 운영용 Kubernetes 컴포넌트를 코드로 관리하는 능력
- Helm 차트 값 관리와 Kustomize 오버레이 분리를 통한 환경 관리
- 모니터링, 인증, 스토리지, 데이터베이스 같은 플랫폼 구성 경험
- 문서화와 표준화된 작업 흐름 설계

## Recent Refresh

이 저장소는 과거에 구축한 GitOps 자산을 현재 채용 포트폴리오 기준으로 다시 정리한 결과물입니다.

- 예제 성격이 강한 불필요한 애플리케이션 제거
- 핵심 운영 컴포넌트 중심으로 구조 단순화
- 루트 및 하위 README를 채용용 설명 중심으로 재작성

## Architecture

```mermaid
graph LR
    A["Git Repository"] --> B["ArgoCD"]
    B --> C["Helm + Kustomize"]
    C --> D["Kubernetes Cluster"]
    D --> E["Platform Services"]
    E --> F["Jenkins / Keycloak / Prometheus / MariaDB / MinIO"]
```

## Repository Structure

```text
.
├── gitops/
│   ├── argocd/              # ArgoCD AppProject / Application 정의
│   └── mgmt/                # 관리 클러스터용 운영 컴포넌트
├── image/                   # 커스텀 컨테이너 이미지
├── terraform/               # Terraform 기반 멀티클라우드 IaC 예제
├── CONTRIBUTING.md
└── README.md
```

### `gitops/mgmt` 주요 구성

- `argocd`: GitOps 엔진 배포
- `jenkins`: CI/CD 서버
- `keycloak`: 인증/인가
- `kube-prometheus-stack`: 모니터링
- `mariadb-galera`: 분산 데이터베이스
- `minio`: S3 호환 오브젝트 스토리지
- `nfs-provisioner`: 스토리지 프로비저닝
- `gpu-operator`: GPU 리소스 운영

## Deployment Pattern

각 운영 컴포넌트는 공통적으로 아래 구조를 따릅니다.

```text
<component>/
├── Makefile
├── helm/
│   ├── values.origin
│   └── values.yaml
└── kustomize/
    ├── base/
    └── overlays/<environment>/
```

배포 흐름은 다음과 같습니다.

1. Helm values를 기반으로 매니페스트 생성
2. Kustomize overlay로 환경별 차이 반영
3. ArgoCD 또는 kubectl로 클러스터에 반영

## Tech Stack

| Category | Tools |
| --- | --- |
| GitOps | ArgoCD |
| Package / Config | Helm, Kustomize |
| Container Platform | Kubernetes, Docker |
| CI/CD | Jenkins, Makefile |
| Monitoring | Kube Prometheus Stack |
| Identity | Keycloak |
| Data / Storage | MariaDB Galera, MinIO, NFS Provisioner |
| IaC | Terraform |

## Quick Start

```bash
cd gitops/mgmt/argocd
make generated
make build
make deploy
```

다른 컴포넌트도 동일하게 `make generated`, `make build`, `make deploy` 흐름을 따릅니다.

## Recommended Reading Order

- [gitops/README.md](gitops/README.md)
- [image/README.md](image/README.md)
- [terraform/README.md](terraform/README.md)

## Suggested Resume Bullet

> ArgoCD, Helm, Kustomize 기반 GitOps 저장소를 설계하여 Kubernetes 운영 컴포넌트 배포를 선언적으로 관리하고, Jenkins, Keycloak, Prometheus, MariaDB, MinIO 등 플랫폼 서비스를 표준화된 구조로 운영했습니다.
