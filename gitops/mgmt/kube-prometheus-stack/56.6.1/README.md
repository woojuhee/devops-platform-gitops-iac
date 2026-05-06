# Kube Prometheus Stack Component

이 디렉토리는 관찰성 확보를 위해 `kube-prometheus-stack`을 배포하는 GitOps 구성을 담고 있습니다.
운영 플랫폼에서 모니터링을 별도 관심사로 다뤘다는 점을 보여주는 핵심 영역입니다.

## What This Component Shows

- Prometheus 기반 모니터링 스택 운영 구성
- Helm 차트 버전 관리와 렌더링 결과 관리
- 모니터링 전용 namespace와 overlay 기반 배포

## Structure

```text
56.6.1/
├── Makefile
├── helm/
│   ├── values.origin
│   └── values.yaml
└── kustomize/
    ├── base/
    └── overlays/mgmt-monitoring/
```

## Workflow

```bash
cd gitops/mgmt/kube-prometheus-stack/56.6.1
make generated
make build
```

## Why It Matters

관찰성은 운영 환경에서 빠질 수 없는 기본 요소입니다.
이 디렉토리는 배포뿐 아니라 운영 이후 상태를 보는 체계까지 함께 고려했다는 점에서 포트폴리오 가치가 큽니다.
