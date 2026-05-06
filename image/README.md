# Container Image Directory

이 디렉토리는 GitOps 저장소에서 사용하는 커스텀 컨테이너 이미지를 관리합니다.
목적은 운영 환경에서 필요한 이미지를 재현 가능하게 빌드하고, 표준화된 방식으로 배포 흐름에 연결하는 것입니다.

## Scope

- `base/`: 범용 베이스 이미지 관리
- `devops/`: 운영 컴포넌트에 맞춘 특화 이미지 관리

## What This Directory Shows

- Dockerfile 기반 이미지 정의 능력
- Makefile을 통한 빌드, 태깅, 푸시 절차 표준화
- 운영 컴포넌트와 연결되는 이미지 관리 방식
- GitOps 저장소와 연계되는 이미지 버전 관리 흐름

## Directory Layout

```text
image/
├── base/
│   └── nginx/
│       └── 1.25.2/
│           ├── Dockerfile
│           ├── Makefile
│           └── README.md
└── devops/
    └── mariadb-galera/
        └── 11/
            ├── Dockerfile
            ├── Makefile
            └── README.md
```

## Standard Workflow

```text
Dockerfile update
  -> local build
  -> runtime check
  -> image tag
  -> registry push
  -> GitOps deployment consumption
```

대부분의 이미지는 아래 명령 흐름을 따릅니다.

```bash
make build
make tag
make push
```

## Current Images

### `base/nginx/1.25.2`
- 웹 서버 또는 리버스 프록시 용도
- 베이스 이미지 관리 및 표준 빌드 흐름 예시

### `devops/mariadb-galera/11`
- 상태 저장형 데이터베이스 구성에 필요한 이미지 예시
- GitOps 운영 컴포넌트와 연결되는 이미지 관리 사례

## Why This Matters For DevOps

이 디렉토리는 다음 역량을 보여줍니다.

- 애플리케이션 배포 이전 단계인 이미지 공급망 관리
- 운영 환경에서 사용할 이미지 버전 통제
- 반복 가능한 빌드 절차와 레지스트리 반영 흐름
- Kubernetes 배포 자산과 컨테이너 이미지의 연결 구조 이해
