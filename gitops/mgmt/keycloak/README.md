# Keycloak Component

이 디렉토리는 Keycloak을 Kubernetes 환경에 배포하기 위한 GitOps 구성을 담고 있습니다.
포트폴리오 관점에서는 인증과 접근 제어를 플랫폼 레벨에서 고려했다는 점을 보여줍니다.

## What This Component Shows

- 인증 서비스의 선언적 배포
- Helm 기반 설정 관리
- 환경 분리를 위한 Kustomize overlay 적용

## Structure

```text
keycloak/
├── Makefile
├── helm/
│   ├── values.origin
│   └── values.yaml
└── kustomize/
    ├── base/
    └── overlays/mgmt-dev/
```

## Workflow

```bash
cd gitops/mgmt/keycloak
make generated
make build
```

## Why It Matters

인증 시스템을 직접 운영 구성에 포함한 경험은 단순 배포를 넘어서 보안과 운영 통합 관점을 보여줍니다.
채용 담당자에게는 플랫폼 서비스 구성의 폭을 설명하는 근거가 됩니다.
