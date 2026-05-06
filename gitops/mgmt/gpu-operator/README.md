# GPU Operator Component

이 디렉토리는 NVIDIA GPU Operator를 Kubernetes 클러스터에 배포하기 위한 GitOps 구성을 담고 있습니다.
일반 웹 애플리케이션 운영을 넘어서 특수 자원 운영까지 다룰 수 있다는 점을 보여주는 고급 영역입니다.

## What This Component Shows

- GPU 리소스 운영용 컴포넌트의 선언적 배포
- 전용 namespace 기반 배포 구조
- Helm과 Kustomize를 결합한 특수 워크로드 관리 방식

## Structure

```text
gpu-operator/
├── Makefile
├── helm/
│   ├── values.origin
│   └── values.yaml
└── kustomize/
    ├── base/
    └── overlays/gpu-operator/
```

## Workflow

```bash
cd gitops/mgmt/gpu-operator
make generated
make build
```

## Why It Matters

GPU Operator는 범용 운영 스택보다 한 단계 더 높은 인프라 관리 범위를 보여줍니다.
채용 관점에서는 노드 자원, 드라이버 의존성, 특수 워크로드 운영 같은 주제를 설명할 수 있는 포인트가 됩니다.
