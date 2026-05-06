# Contributing Guide

이 저장소는 GitOps, IaC, 이미지 빌드 자산을 함께 관리하는 포트폴리오 성격의 프로젝트입니다.
기여 시에는 구조의 일관성과 변경 이력의 가독성을 가장 중요하게 봅니다.

## Principles

- 모든 변경은 가능한 한 Git 이력으로 설명 가능해야 합니다.
- 운영 설정은 선언적으로 유지합니다.
- 환경별 차이는 `values.yaml` 또는 `kustomize/overlays/`에 분리합니다.
- 자동 생성물과 수동 작성 파일의 역할을 섞지 않습니다.

## Commit Style

커밋 메시지는 아래 형식을 따릅니다.

```text
<type>: <description>
```

자주 사용하는 타입:

- `feat`: 기능 또는 구성 추가
- `fix`: 동작 오류 수정
- `docs`: 문서 수정
- `refactor`: 구조 개선
- `chore`: 버전, 설정, 유지보수 작업
- `ci`: 파이프라인 관련 변경

예시:

```bash
git commit -m "docs: refine portfolio README for resume review"
git commit -m "chore: upgrade ArgoCD values"
git commit -m "fix: correct kustomize overlay path"
```

## GitOps Changes

`gitops/` 아래를 수정할 때는 다음 순서를 권장합니다.

1. Helm 값 또는 Kustomize overlay 수정
2. `make generated` 실행
3. `make build`로 결과 확인
4. 필요한 경우 `make deploy` 또는 별도 검증 진행

새 컴포넌트를 추가할 때도 기존 패턴을 유지해 주세요.

```text
<component>/
├── Makefile
├── helm/
└── kustomize/
```

## Image Changes

`image/` 아래를 수정할 때는 다음을 확인합니다.

1. `make build`가 정상 동작하는지 확인
2. 필요하면 컨테이너 실행으로 기본 동작 점검
3. 태그 전략과 디렉토리 버전이 일치하는지 확인

## Terraform Changes

`terraform/` 아래를 수정할 때는 다음 순서를 권장합니다.

1. `terraform fmt`
2. `terraform validate`
3. `terraform plan`
4. 검토 후 적용

상태 파일과 로컬 캐시 파일은 커밋하지 않습니다.

## Pull Request Notes

- 무엇을 바꿨는지보다 왜 바꿨는지가 드러나면 좋습니다.
- 포트폴리오 성격상 새 기술을 추가할 때는 “운영 역량을 어떻게 보여주는지”가 설명되어야 합니다.
- 문서 변경도 실제 디렉토리 구조와 맞아야 합니다.
