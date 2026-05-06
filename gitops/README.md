# GitOps Directory

이 디렉토리는 Kubernetes 운영 리소스를 Git 기반으로 관리하기 위한 GitOps 구성 모음입니다.
핵심 목적은 운영 컴포넌트를 선언적으로 배포하고, 환경별 차이를 일관된 구조로 관리하는 것입니다.

## Scope

`gitops/`는 두 가지 역할로 나뉩니다.

- `mgmt/`: 관리 클러스터에 배포되는 운영 컴포넌트 정의
- `argocd/`: ArgoCD AppProject, Application 같은 상위 GitOps 리소스 정의

## GitOps Flow

```text
Git Commit
  -> Helm values update
  -> manifest generation
  -> Kustomize overlay build
  -> ArgoCD sync
  -> Kubernetes desired state reconciliation
```

## Directory Layout

```text
gitops/
├── argocd/
│   └── mgmt/
│       └── kustomize/
│           ├── base/
│           └── overlays/
└── mgmt/
    ├── argocd/
    ├── gpu-operator/
    ├── jenkins/
    ├── keycloak/
    ├── kube-prometheus-stack/
    ├── mariadb-galera/
    ├── minio/
    └── nfs-provisioner/
```

## Standard Component Pattern

대부분의 컴포넌트는 같은 패턴으로 구성됩니다.

```text
<component>/
├── Makefile
├── helm/
│   ├── values.origin
│   └── values.yaml
└── kustomize/
    ├── base/
    └── overlays/<env>/
```

이 패턴으로 얻는 장점은 다음과 같습니다.

- 차트 원본과 실제 운영 설정을 분리
- 환경별 patch 및 namespace 차이를 overlay로 분리
- 공통 명령(`make generated`, `make build`, `make deploy`) 유지

## Main Components

### `mgmt/argocd`
- ArgoCD 자체를 배포하는 부트스트랩 영역
- GitOps 운영의 시작점

### `mgmt/jenkins`
- CI/CD 서버 운영 구성
- Helm values와 Kustomize overlay를 통한 배포 관리

### `mgmt/keycloak`
- 인증 및 접근 제어 구성
- 운영 플랫폼 보안 영역을 포트폴리오에 포함

### `mgmt/kube-prometheus-stack`
- Prometheus, Grafana 기반 모니터링 스택
- 관찰성 구성 경험을 보여주는 핵심 영역

### `mgmt/mariadb-galera`
- 상태 저장형 데이터베이스 클러스터 운영 예제
- 애플리케이션이 아닌 플랫폼 관점의 데이터 계층 구성

### `mgmt/minio`
- S3 호환 오브젝트 스토리지 구성

### `mgmt/nfs-provisioner`
- 동적 볼륨 프로비저닝을 위한 스토리지 계층 구성

### `mgmt/gpu-operator`
- GPU 리소스 운영 및 노드 확장성 관련 구성

## Example Workflow

```bash
cd gitops/mgmt/jenkins
make generated
make build
make deploy
```

## Component Guides

- [mgmt/argocd/README.md](mgmt/argocd/README.md)
- [mgmt/gpu-operator/README.md](mgmt/gpu-operator/README.md)
- [mgmt/jenkins/README.md](mgmt/jenkins/README.md)
- [mgmt/keycloak/README.md](mgmt/keycloak/README.md)
- [mgmt/kube-prometheus-stack/56.6.1/README.md](mgmt/kube-prometheus-stack/56.6.1/README.md)
- [mgmt/mariadb-galera/README.md](mgmt/mariadb-galera/README.md)
- [mgmt/minio/README.md](mgmt/minio/README.md)
- [mgmt/nfs-provisioner/README.md](mgmt/nfs-provisioner/README.md)

## Why This Matters For DevOps

이 디렉토리는 다음 역량을 직접 보여줍니다.

- Kubernetes 운영 구성의 코드화
- 반복 가능한 배포 절차 표준화
- 운영 컴포넌트별 설정 추적 가능성 확보
- Git 변경 이력과 실제 클러스터 상태를 연결하는 GitOps 설계
