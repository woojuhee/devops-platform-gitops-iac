# ArgoCD Component

이 디렉토리는 GitOps 운영의 시작점인 ArgoCD 자체 배포 구성을 담고 있습니다.
플랫폼 관점에서 보면 이 영역은 "클러스터가 Git 상태를 계속 추적하게 만드는 부트스트랩" 역할입니다.

## What This Component Shows

- GitOps 엔진 자체를 코드로 관리하는 방식
- Helm 값과 Kustomize overlay를 결합한 운영 패턴
- 이후 운영 컴포넌트들이 동기화될 기반 구성

## Structure

```text
argocd/
├── Makefile
├── helm/
│   ├── values.origin
│   └── values.yaml
└── kustomize/
    ├── base/
    └── overlays/argo-cd/
```

## Workflow

```bash
cd gitops/mgmt/argocd
make generated
make build
make deploy
```

## Why It Matters

ArgoCD는 이 저장소 전체의 운영 모델을 가능하게 하는 핵심 컴포넌트입니다.
이 디렉토리는 단순한 앱 배포가 아니라, Git 기반 운영 체계를 부트스트랩하는 경험을 보여줍니다.
