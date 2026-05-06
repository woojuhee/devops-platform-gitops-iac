# Jenkins Component

이 디렉토리는 Jenkins를 Kubernetes 운영 컴포넌트로 배포하기 위한 GitOps 구성을 담고 있습니다.
CI 서버를 애플리케이션이 아닌 플랫폼 서비스로 관리한다는 점을 보여주는 예시입니다.

## What This Component Shows

- Jenkins Helm 차트 값 관리
- 환경별 Kustomize overlay 적용
- 표준 Makefile 기반 배포 절차

## Structure

```text
jenkins/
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
cd gitops/mgmt/jenkins
make generated
make build
```

## Why It Matters

이 구성은 CI/CD 도구도 클러스터 운영 자산처럼 선언적으로 관리할 수 있음을 보여줍니다.
채용 관점에서는 배포 파이프라인 도구를 직접 운영 환경에 맞게 다뤄본 경험으로 읽힐 수 있습니다.
