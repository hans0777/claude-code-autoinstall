# USER-GUIDE.md — 사용자 가이드

> 이 파일을 **제일 먼저** 읽어주세요. 5분이면 끝납니다.

안녕하세요! 이 패키지는 Claude Code를 **쉽게 설치**할 수 있도록 도와드립니다.

코딩 경험이 전혀 없어도 괜찮습니다. 아래 단계만 따라하시면 됩니다.

---

## 이 파일에는 무엇이 있나요?

기본적인 클로드 코드 세팅 방법이 문서화되어 있고, 해당 문서를 **Cowork**가 학습 후 컴퓨터를 제어하여 터미널에서 직접 클로드 코드를 설치합니다.

---

## 패키지 구성

| 파일 | 용도 | 누가 사용? |
|------|------|----------|
| `시작하기.txt` | 빠른 시작 안내 | 사용자 |
| `USER-GUIDE.md` | 사용자 가이드 (이 파일) | 사용자 |
| `CLAUDE-RUNBOOK.md` | Cowork가 읽고 실행하는 파일 (**수정 금지**) | Cowork |
| `cc-setup.sh` | 복구 스크립트 (Mac/Linux/WSL) | 사용자 (필요 시) |
| `cc-setup.ps1` | 복구 스크립트 (Windows) | 사용자 (필요 시) |
| `templates/` | CLAUDE.md / Harness / RTK / LLM WIKI 템플릿 | Cowork가 사용 |
| `mcp/` | 대표 MCP 2개 설치 가이드 | Cowork가 사용 |
| `references/` | 공식 문서 / 명령어 / 모범사례 모음 | Cowork가 학습 |

---

## 빠른 시작 (4단계)

### 1단계: 컴퓨터 사용 권한 활성화 (최초 1회)

Claude Desktop 앱을 실행하고:
```
프로필 > 설정 > 데스크탑 앱(일반) > 컴퓨터 사용 > 허용
```

> 이미 활성화되어 있으면 다음 단계로 넘어가세요.

### 2단계: Cowork 모드 시작

Claude Desktop 앱 **왼쪽 사이드바 상단 탭**에서 `Chat / Cowork / Code` 중 **Cowork**를 클릭하세요.

### 3단계: CLAUDE-RUNBOOK.md 드래그

이 패키지에 있는 `CLAUDE-RUNBOOK.md` 파일을 **Cowork 채팅창에 그대로 드래그**하세요.

### 4단계: 시작 프롬프트 붙여넣고 Enter

아래 시작 프롬프트를 복사해서 채팅창에 붙여넣은 뒤 Enter를 누르세요.

```
첨부한 CLAUDE-RUNBOOK.md를 처음부터 끝까지 읽고,
나에게 맞는 Claude Code 환경을 자동으로 설치해줘.

먼저 내 도메인(직업/전문 영역)을 한 번 물어보고,
그에 맞는 Harness 템플릿을 적용해줘.
RTK / LLM WIKI 토큰 경량화 세팅도 같이 적용하고,
대표 MCP 2개 중 어떤 걸 설치할지도 물어봐줘.

설치 도중 막히면 cc-setup.sh (Mac/Linux) 또는
cc-setup.ps1 (Windows) 복구 스크립트를 사용해줘.
```

**그 다음은 Cowork가 알아서 진행합니다.**
질문에 답하고, 권한 요청은 승인만 해주세요.

---

## Cowork가 진행하는 흐름

```
1. 도메인(직업/전문 영역) 인터뷰
        ↓
2. Node.js 설치 확인 (없으면 설치)
        ↓
3. Claude Code 설치 (npm install -g @anthropic-ai/claude-code)
        ↓
4. 인증 (브라우저로 로그인)
        ↓
5. CLAUDE.md 작성 (Harness 템플릿 + 도메인 적용)
        ↓
6. RTK 세팅 (토큰 경량화)
        ↓
7. LLM WIKI 세팅 (토큰 경량화)
        ↓
8. 대표 MCP 2개 중 1개 선택 설치
        ↓
9. 동작 확인 및 마무리
```

---

## 예상 소요 시간

- **정상 진행 시:** 30~60분
- **복구 스크립트 사용 시:** +5~10분 추가

---

## 막혔을 때 — 복구 스크립트 사용법

Cowork가 어떤 단계에서 멈추거나 오류가 반복되면 복구 스크립트를 실행하세요.

### Windows (PowerShell)

```powershell
powershell -ExecutionPolicy Bypass -File .\cc-setup.ps1
```

### Mac / Linux / WSL (Terminal)

```bash
bash cc-setup.sh
```

스크립트가 끝나면 다시 Cowork에 돌아가서 멈췄던 지점부터 진행해 달라고 요청하세요.

---

## 자주 묻는 질문

**Q. 컴퓨터를 잘 모르는데 정말 가능한가요?**
네. Cowork가 직접 컴퓨터를 제어해서 진행하기 때문에, 사용자는 권한 요청을 승인하고 질문에 답만 하면 됩니다.

**Q. Mac/Linux/Windows 다 되나요?**
네. 모든 운영체제에서 동작합니다. 복구 스크립트만 OS별로 다릅니다.

**Q. 비용은요?**
Claude Code 자체는 Anthropic 구독(Pro/Max)에 포함됩니다. API 키 별도 결제가 아닙니다.

**Q. 설치 도중 멈췄어요.**
1) 복구 스크립트 실행 (`cc-setup.sh` 또는 `cc-setup.ps1`)
2) Cowork에 "어디서 막혔는지 확인하고 이어서 진행해줘" 라고 말하기
3) 그래도 안 되면 Claude Desktop을 재시작하고 다시 RUNBOOK 드래그

**Q. 도메인을 잘못 선택했어요.**
Cowork에 "도메인을 다시 골라서 CLAUDE.md를 다시 만들어줘" 라고 요청하면 됩니다. 기존 파일을 백업하고 새로 작성합니다.

---

## 다음 단계

설치가 끝나면 터미널에서 `claude` 명령어로 Claude Code를 실행할 수 있습니다.

처음 사용하는 명령어 추천:
- `claude` — 시작
- `/init` — 프로젝트에 CLAUDE.md 생성
- `/help` — 도움말
- `/agents` — 사용 가능한 에이전트 목록

자세한 명령어는 `references/claude-code-commands.md`를 참고하세요.

---

> 막히면 `cc-setup.sh` / `cc-setup.ps1`를 실행하세요.
> 그래도 안 되면 Claude Desktop을 재시작하고 처음부터 다시 시도하세요.
