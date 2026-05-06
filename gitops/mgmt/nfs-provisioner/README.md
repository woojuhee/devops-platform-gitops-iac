# NFS Provisioner Component

이 디렉토리는 동적 볼륨 프로비저닝을 위한 NFS provisioner 배포 구성을 담고 있습니다.
상태 저장형 워크로드 운영을 위해 스토리지 계층까지 고려했다는 점을 보여줍니다.

## What This Component Shows

- 스토리지 프로비저너의 선언적 배포
- Helm 기반 구성 관리
- Kubernetes persistent volume 운영에 대한 이해

## Structure

```text
nfs-provisioner/
├── Makefile
├── helm/
│   └── values.yaml
└── kustomize/
    ├── base/
    └── overlays/mgmt-dev/
```

## Workflow

```bash
cd gitops/mgmt/nfs-provisioner
make generated
make build
```

## Why It Matters

스토리지 프로비저닝은 운영 환경에서 상태 저장형 서비스와 직접 연결됩니다.
이 컴포넌트는 Kubernetes 리소스만이 아니라 실제 운영 기반 요소까지 GitOps로 관리하려는 관점을 보여줍니다.
