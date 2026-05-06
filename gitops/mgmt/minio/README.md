# MinIO Component

이 디렉토리는 MinIO를 Kubernetes 운영 환경에 배포하기 위한 GitOps 구성을 담고 있습니다.
오브젝트 스토리지를 플랫폼 서비스로 운영 구성에 포함했다는 점을 보여주는 영역입니다.

## What This Component Shows

- S3 호환 오브젝트 스토리지의 선언적 배포
- Helm values 기반 스토리지 설정 관리
- 환경별 namespace를 반영한 Kustomize overlay 구성

## Structure

```text
minio/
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
cd gitops/mgmt/minio
make generated
make build
```

## Why It Matters

MinIO 구성은 단순 애플리케이션 배포가 아니라, 플랫폼에서 공용으로 사용하는 저장소 계층을 관리하는 경험을 보여줍니다.
채용 관점에서는 데이터 저장, 백업, 아티팩트 관리 같은 운영 시나리오를 확장해서 설명할 수 있습니다.
