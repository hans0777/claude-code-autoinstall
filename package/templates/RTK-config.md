# RTK 세팅 가이드 — 토큰 경량화

> RTK = **R**educe **T**oken **K**onsumption.
> Claude Code가 불필요한 컨텍스트를 적게 적재하도록 설정합니다.

---

## 왜 필요한가?

Claude Code는 매번 응답할 때마다 컨텍스트 전체를 모델에 보냅니다.
컨텍스트가 크면:
- 비용 증가 (요청당 토큰 수 비례)
- 속도 저하
- 응답 품질 저하 (모델이 중요한 부분 놓침)

RTK는 이 컨텍스트를 **자동으로 가볍게 유지**하는 설정입니다.

---

## 적용 방법

### 1. settings.json에 자동 압축 임계값 설정

`~/.claude/settings.json` (Mac/Linux) 또는 `%USERPROFILE%\.claude\settings.json` (Windows) 열기:

```json
{
  "autoCompact": {
    "enabled": true,
    "threshold": 0.75
  },
  "context": {
    "excludePatterns": [
      "node_modules/**",
      ".git/**",
      "dist/**",
      "build/**",
      ".next/**",
      "*.log",
      "*.lock",
      "*.min.js",
      "*.min.css",
      "package-lock.json",
      "yarn.lock",
      "pnpm-lock.yaml"
    ]
  }
}
```

> Cowork가 기존 settings.json을 읽고 위 키들을 머지해서 저장합니다.

### 2. CLAUDE.md에 RTK 규칙 추가

CLAUDE.md 안에 다음 섹션을 추가:

```markdown
## 컨텍스트 적재 규칙 (RTK)

- 큰 파일(>500줄)은 먼저 부분만 읽고 필요할 때만 추가 읽기
- 디렉터리 탐색은 Glob 패턴 우선, 전체 ls 금지
- node_modules, .git, dist, build는 절대 읽지 않음
- 검색은 Grep 우선, cat | grep 같은 비효율 명령 금지
- 한 번 읽은 파일을 같은 응답에서 다시 읽지 않음
```

### 3. 자주 쓰는 ignore 파일 만들기

프로젝트 루트에 `.claudeignore` 생성:

```
# 빌드 산출물
dist/
build/
out/
.next/
.nuxt/
.output/

# 의존성
node_modules/
vendor/
.venv/
__pycache__/

# 잠금 파일
package-lock.json
yarn.lock
pnpm-lock.yaml
poetry.lock
Cargo.lock

# 로그·캐시
*.log
.cache/
.parcel-cache/

# 환경 파일
.env*
!.env.example

# OS·에디터
.DS_Store
.vscode/
.idea/

# 미디어 (필요할 때만 읽도록)
*.mp4
*.mov
*.zip
*.tar.gz
```

---

## 효과 측정

설정 전후로 같은 작업을 시켜보고 토큰 사용량 비교:
```bash
claude --usage
```

일반적인 절감폭: **30~60%**

---

## 트러블슈팅

**Q. 자동 압축이 너무 자주 발생해요.**
→ `threshold`를 0.85로 올려보세요.

**Q. 필요한 파일을 못 읽는다고 해요.**
→ `.claudeignore`에서 해당 패턴 제거.

**Q. settings.json을 잘못 건드렸어요.**
→ `~/.claude/settings.json.bak`을 복원 (Cowork가 백업해 둠).
