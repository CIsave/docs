# 캐시

빌드를 빠르게 하는 비결은 같은 작업을 두 번 하지 않는 것입니다. CIsave는 기존 캐시를 더 빠르게 만들고, 넉넉한 저장 공간까지 제공합니다.

## 별도 설정 없는 `actions/cache` 가속

`actions/cache`, `cache: pnpm`을 설정한 `actions/setup-node`, `Swatinem/rust-cache` 같은 액션을 그대로 쓰세요. CIsave 러너에서는 캐시 저장과 복원이 러너 가까이에 있는 CIsave 캐시 스토리지에서 자동으로 처리됩니다. **워크플로 수정은 필요 없습니다.**

```yaml
- uses: actions/cache@v4
  with:
    path: ~/.cache/go-build
    key: go-${{ runner.os }}-${{ hashFiles('**/go.sum') }}
```

기대 효과: 대용량 의존성·빌드 캐시의 복원이 빨라지고, 저장소당 10 GB 제한에 걸릴 일도 없습니다.

## 조직당 100 GB 무료

- 모든 조직(개인 또는 GitHub 조직)에 **100 GB 캐시 스토리지가 무료**로 제공됩니다.
- 초과분은 실제 사용량 기준으로 **GB·월당 $0.08**가 청구됩니다.
- **트래픽 비용 $0** — 캐시를 복원할 때 전송 요금이 발생하지 않습니다.

## 중복 제거

동일한 콘텐츠는 한 번만 저장됩니다. 여러 브랜치나 작업이 같은 의존성 트리를 저장해도 스토리지 사용량에는 한 번만 반영됩니다.

## 보관 기간

한동안 사용되지 않은 캐시는 자동으로 정리되므로, 오래된 브랜치가 할당량을 잡아먹지 않습니다. 콘솔의 **스토리지**에서 사용량을 확인하고 보관 정책을 조정할 수 있습니다(또는 `PUT /api/v1/orgs/{orgID}/storage/policy` 사용, [REST API](api.md) 참고).

## 컴파일러 캐시

러너에는 `sccache`가 기본 설치되어 있습니다. `actions/cache`와 함께 쓰면 Rust와 C/C++ 빌드가 크게 빨라집니다.

```yaml
env:
  RUSTC_WRAPPER: sccache
  SCCACHE_DIR: ~/.cache/sccache
```

스토리지 과금 방식은 [결제](billing.md)를 참고하세요.
