# 워크플로 마이그레이션

CIsave로의 전환은 `runs-on:` 한 줄만 바꾸면 됩니다. 워크플로의 나머지 부분은 손댈 필요가 없습니다.

## 한 줄 변경

```yaml
# Before
runs-on: ubuntu-latest

# After (x86_64, 4 vCPU)
runs-on: cisave-4vcpu-ubuntu-2404

# Or ARM64 for an extra ~10% savings
runs-on: cisave-4vcpu-arm64-ubuntu-2404
```

전체 라벨은 [러너](runners.md)에서 확인하세요.

## 매트릭스 빌드

두 아키텍처에서 병렬로 테스트할 수 있습니다.

```yaml
jobs:
  test:
    strategy:
      matrix:
        runner:
          - cisave-4vcpu-ubuntu-2404
          - cisave-4vcpu-arm64-ubuntu-2404
    runs-on: ${{ matrix.runner }}
    steps:
      - uses: actions/checkout@v4
      - run: go test ./...
```

러너 사양을 매트릭스 차원으로 두면 속도와 비용 사이의 최적 균형점을 찾을 수 있습니다.

## 마이그레이션 PR 마법사 (클릭 한 번)

파일을 직접 고치기 번거롭다면 콘솔에서 **GitHub → 워크플로 전환**으로 이동하세요.

1. 저장소를 선택합니다.
2. 미리보기: CIsave가 `.github/workflows/`를 스캔해 모든 `runs-on: ubuntu-*` 줄과 함께 추천 CIsave 라벨, 예상 월간 절감액을 보여 줍니다.
3. 필요하면 라벨을 조정한 뒤 **풀 리퀘스트 생성**을 클릭합니다.

CIsave가 저장소에 풀 리퀘스트를 엽니다. 내용을 검토하고 CIsave에서 CI가 통과하는 것을 확인한 뒤 머지하세요.

## 단계적 도입 팁

- 실행 빈도가 높은 워크플로(푸시마다 도는 테스트 등) 하나로 시작하면 절감 효과를 빠르게 확인할 수 있습니다.
- macOS나 Windows가 필요한 작업은 GitHub 호스팅 러너에 그대로 두세요. CIsave 러너는 Ubuntu 24.04입니다.
- `services:` 컨테이너와 Docker 빌드를 쓰는 작업도 별도 설정 없이 동작합니다.

## 되돌리기

`runs-on:`을 다시 `ubuntu-latest`로 바꾸면 됩니다. 종속(lock-in)은 전혀 없습니다.
