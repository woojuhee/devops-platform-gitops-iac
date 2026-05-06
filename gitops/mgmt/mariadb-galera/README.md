# MariaDB Galera Component

이 디렉토리는 상태 저장형 데이터베이스 클러스터인 MariaDB Galera를 GitOps 방식으로 관리하기 위한 구성입니다.
단순 stateless 서비스가 아니라 데이터 계층까지 선언적으로 다루려 했다는 점이 핵심입니다.

## What This Component Shows

- 상태 저장형 워크로드 운영 구성
- Helm values 기반 데이터베이스 설정 관리
- 환경별 Kustomize overlay 적용

## Structure

```text
mariadb-galera/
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
cd gitops/mgmt/mariadb-galera
make generated
make build
```

## Why It Matters

데이터베이스처럼 운영 부담이 큰 컴포넌트를 코드로 관리하려는 시도는 플랫폼 엔지니어링 관점의 깊이를 보여줍니다.
이 포트폴리오에서는 스토리지, 상태 관리, 운영 일관성에 대한 고민을 설명할 수 있는 영역입니다.
