# LLM WIKI 세팅 가이드 — 토큰 경량화

> 자주 쓰는 지식을 외부 위키 파일로 분리해서, 호출 시점에만 읽도록 만드는 설정.

---

## 왜 필요한가?

CLAUDE.md에 모든 정보를 다 넣으면 매 요청마다 전체가 컨텍스트로 적재됩니다.
실제로는 **응답마다 필요한 정보가 다릅니다**.

LLM WIKI는:
- 자주 쓰는 지식을 작은 파일들로 분리
- 인덱스(`wiki/INDEX.md`)만 항상 적재
- 실제 내용은 **필요한 순간에만** 읽음

→ CLAUDE.md를 작게 유지하면서도 풍부한 지식 베이스 활용 가능.

---

## 폴더 구조

프로젝트 루트에 `wiki/` 폴더 생성:

```
프로젝트/
├── CLAUDE.md
└── wiki/
    ├── INDEX.md              # 어떤 파일에 무엇이 있는지 (항상 적재됨)
    ├── tone.md               # 톤·문체 가이드
    ├── audience.md           # 타깃 정의
    ├── domain-terms.md       # 도메인 용어 사전
    ├── examples/             # 모범 사례
    │   ├── good-script.md
    │   └── good-blog.md
    ├── policies/             # 규칙·정책
    │   ├── style-guide.md
    │   └── compliance.md
    └── templates/            # 자주 쓰는 양식
        ├── meeting-notes.md
        └── weekly-report.md
```

---

## INDEX.md 형식

```markdown
# Wiki 인덱스

> 이 파일은 항상 적재됩니다. 다른 wiki 파일은 필요할 때만 Read하세요.

## 톤·문체
- `wiki/tone.md` — 친근하고 실용적인 톤 가이드
- `wiki/audience.md` — 타깃 페르소나 정의

## 도메인 지식
- `wiki/domain-terms.md` — 자주 쓰는 용어 사전

## 모범 사례
- `wiki/examples/good-script.md` — 잘 된 스크립트 예시 5개
- `wiki/examples/good-blog.md` — 잘 된 블로그 예시 3개

## 정책·규칙
- `wiki/policies/style-guide.md` — 작성 스타일 가이드
- `wiki/policies/compliance.md` — 표시광고법 등 규제 준수

## 양식
- `wiki/templates/meeting-notes.md` — 회의록 양식
- `wiki/templates/weekly-report.md` — 주간 보고서 양식
```

---

## CLAUDE.md에 wiki 사용 규칙 추가

```markdown
## Wiki 사용 규칙

- `wiki/INDEX.md`는 항상 적재되어 있다.
- 작업이 들어오면 INDEX를 보고 관련 wiki 파일을 식별한다.
- 필요한 wiki 파일만 Read한다. 전체 적재 금지.
- 한 번 읽은 wiki는 같은 작업 안에서 다시 읽지 않는다.
- 사용자가 새로운 지식을 알려주면 적절한 wiki 파일에 추가한다.
- 새 wiki 파일을 만들면 INDEX.md에도 항목을 추가한다.
```

---

## 시작 시 권장 wiki 파일 (도메인별)

### 콘텐츠 크리에이터
- `tone.md` (필수)
- `audience.md` (필수)
- `examples/good-script.md`
- `policies/compliance.md` (광고 표시 규제)

### 개발자
- `architecture.md` (시스템 구조)
- `coding-style.md`
- `commit-conventions.md`

### 마케터
- `personas.md` (필수)
- `claims.md` (검증된 통계)
- `competitors.md`

### 일반 업무
- `contacts.md`
- `templates/` (자주 쓰는 양식)

---

## 효과 측정

설정 전후 비교:
- CLAUDE.md만 사용: 5,000~10,000 토큰 매 요청 적재
- LLM WIKI 사용: 1,500~3,000 토큰 (INDEX) + 필요한 파일만

일반적인 절감폭: **40~70%** (지식 베이스가 커질수록 효과 큼)

---

## 시작하기

1. 프로젝트 폴더에 `wiki/` 디렉터리 생성
2. `wiki/INDEX.md` 만들기 (위 형식)
3. CLAUDE.md에 "Wiki 사용 규칙" 섹션 추가
4. 첫 wiki 파일 1~2개 작성 (예: `tone.md`)
5. 사용하면서 점진적으로 추가

> Cowork가 자동으로 1~4단계까지 처리해 둡니다.
