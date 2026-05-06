# Claude Code 모범사례 (한국어)

> 실전에서 검증된 사용 패턴 모음. 처음 1~2주 동안 이대로만 따라해도 충분합니다.

## 1. 시작은 항상 CLAUDE.md부터

새 프로젝트를 시작하면 가장 먼저 `CLAUDE.md`를 만드세요.

```bash
claude
> /init
```

또는 패키지에 포함된 `templates/CLAUDE-master.md`를 복사해서 사용.

**CLAUDE.md에 꼭 들어가야 할 것:**
- 프로젝트 한 줄 소개
- 응답 언어·톤
- 작업 디렉터리 규칙
- "절대 하지 말 것" 목록

## 2. 작은 단위로 일을 시킨다

❌ 나쁜 예: "쇼핑몰 사이트 다 만들어줘"
✅ 좋은 예: "장바구니 페이지 HTML/CSS만 만들어줘. 데이터는 빈 상태로 두고."

작은 단위 → 검증 → 다음 단계. 이 사이클이 가장 빠르고 안정적입니다.

## 3. 코드 변경은 항상 git과 함께

```bash
# Claude가 변경하기 전에
git status
git add . && git commit -m "before claude"

# 변경 후 마음에 안 들면
git diff
git checkout .   # 되돌리기
```

git이 익숙하지 않으면 Claude에게 "변경 전후 차이 보여줘"라고 요청.

## 4. 컨텍스트가 길어지면 /compact 또는 /clear

대화가 길어지면 응답 품질이 떨어집니다.
- `/compact` — 대화를 요약해서 압축
- `/clear` — 완전히 초기화 (CLAUDE.md만 유지)

토큰 비용도 절약됩니다.

## 5. 에이전트를 활용한다

복잡한 작업은 에이전트에게 맡기세요. `/agents`로 목록 확인.

자주 쓰는 에이전트:
- **explore** — 코드베이스 탐색
- **plan** — 구현 계획 수립
- **code-reviewer** — 코드 리뷰

## 6. 권한 요청은 신중하게

Claude가 권한을 요청하면 항상 한 번 더 생각:
- 어떤 폴더에 접근하려는지
- 어떤 명령어를 실행하려는지
- 외부로 데이터를 보내는지

거절해도 작업은 다른 방법으로 이어집니다.

## 7. 자주 쓰는 패턴은 슬래시 커맨드로 만든다

`.claude/commands/리뷰.md` 파일을 만들면 `/리뷰`로 호출 가능:

```markdown
---
description: 변경사항을 한국어로 리뷰해줘
---

git diff를 보고 변경사항을 한국어로 정리해줘.
1. 무엇이 변경됐는지
2. 왜 변경됐을지 (추측)
3. 잠재적 위험 요소
```

## 8. 인터뷰가 끝나면 인터뷰 모드를 명시적으로 종료

기획·인터뷰가 길어지면 "인터뷰 종료. 이제 코드 작성해줘"라고 명확히 전환.

## 9. 잘 안 되면 새 세션에서 다시 시작

같은 문제로 5번 이상 반복되면:
- `/clear`로 완전 초기화
- 또는 터미널을 닫고 새로 `claude` 실행
- 그래도 안 되면 모델을 바꿔보기 (`/model`)

## 10. 패키지·의존성은 Claude에게 맡기지 마세요

```bash
# Claude가 npm install ...을 제안해도
# 한 번 멈추고 본인이 직접 실행하는 걸 권장
```

이유: 의도치 않은 패키지 추가, 메이저 버전 업그레이드 방지.

---

## 비용 관리

`/cost`로 현재 세션 토큰 사용량을 확인.

비용 절감 팁:
- 작은 작업은 Haiku 모델 사용 (`/model haiku`)
- 코드 작성·복잡한 추론은 Sonnet 또는 Opus
- RTK·LLM WIKI 적용 (이 패키지에 포함됨)
- 긴 세션은 `/compact` 자주 사용

---

## 더 자세한 자료

- [Anthropic 공식 모범사례](https://www.anthropic.com/engineering/claude-code-best-practices)
- [한국어 입문 가이드 — CC101](https://cc101.axwith.com)
- [GitHub awesome-claude-code](https://github.com/topics/claude-code)
