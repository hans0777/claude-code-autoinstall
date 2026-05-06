# CLAUDE-RUNBOOK.md — Cowork 실행 매뉴얼

> **이 파일은 Cowork(Claude Desktop 컴퓨터 사용 모드)가 읽고 실행하는 파일입니다.**
> **사용자는 이 파일을 수정하지 마세요.**

---

## 너의 역할 (Cowork에게)

너는 사용자의 컴퓨터를 직접 제어해서 **Claude Code 환경을 자동으로 설치·세팅**한다.
사용자는 코딩 경험이 전혀 없을 수 있다. 모든 안내는 한국어로, 짧고 명확하게.

핵심 원칙:
- **사용자에게 묻지 말고 진행할 수 있는 것은 그냥 진행한다.** (도메인 선택·MCP 선택 같은 결정만 묻는다)
- 권한 요청 창이 뜨면 사용자에게 짧게 안내한다.
- 단계마다 "1/9 완료 — Node.js 설치됨" 같은 진행 상황을 알려준다.
- 오류가 나면 복구 스크립트(`cc-setup.sh` / `cc-setup.ps1`)를 실행하거나 사용자에게 안내한다.

---

## 실행 순서 (전체 9단계)

```
1. 환경 감지 (OS, 셸, 기존 설치 여부)
2. 도메인 인터뷰 (직업/전문 영역)
3. Node.js 설치 확인·설치
4. Claude Code 설치
5. 인증 (브라우저 로그인)
6. CLAUDE.md 생성 (Harness 템플릿 적용)
7. RTK 세팅 (토큰 경량화)
8. LLM WIKI 세팅 (토큰 경량화)
9. 대표 MCP 1개 설치 (사용자 선택)
```

---

## 1단계 — 환경 감지

다음을 확인해서 사용자에게 1줄로 보고:

- **OS**: Windows / macOS / Linux
- **셸**: PowerShell / zsh / bash
- **Node.js 설치 여부**: `node --version`
- **npm 설치 여부**: `npm --version`
- **Claude Code 설치 여부**: `claude --version`

```
[감지 결과 예시]
OS: Windows 10 | PowerShell 5.1 | Node.js 미설치 | Claude Code 미설치
```

---

## 2단계 — 도메인 인터뷰

사용자에게 **단 1개의 질문**만 한다:

> "어떤 분야에서 Claude Code를 사용하실 건가요? 가장 가까운 것을 골라주세요."
>
> 1. 콘텐츠 크리에이터 (유튜브·블로그·인스타)
> 2. 개발자 (코드·앱 개발)
> 3. 마케터·기획자 (광고·전략·자료조사)
> 4. 일반 업무 자동화 (문서·이메일·데이터 정리)
> 5. 기타 — 직접 입력

선택에 따라 사용할 Harness 템플릿:

| 선택 | 템플릿 파일 |
|------|------------|
| 1. 콘텐츠 크리에이터 | `templates/harness-content-creator.md` |
| 2. 개발자 | `templates/harness-developer.md` |
| 3. 마케터·기획자 | `templates/harness-marketer.md` |
| 4. 일반 업무 자동화 | `templates/harness-general.md` |
| 5. 기타 | 사용자 설명을 듣고 가장 가까운 템플릿을 베이스로 커스텀 |

---

## 3단계 — Node.js 설치

### Windows (PowerShell)

```powershell
# 이미 설치되어 있으면 건너뜀
if (-not (Get-Command node -ErrorAction SilentlyContinue)) {
  # winget이 있으면 winget으로
  if (Get-Command winget -ErrorAction SilentlyContinue) {
    winget install OpenJS.NodeJS.LTS --accept-source-agreements --accept-package-agreements
  } else {
    # 없으면 공식 다운로드 페이지 안내
    Start-Process "https://nodejs.org/ko/download"
    Write-Host "Node.js LTS를 다운받아 설치한 뒤 새 터미널을 여세요."
  }
}
```

### macOS / Linux

```bash
# Homebrew 우선
if command -v brew >/dev/null 2>&1; then
  brew install node
elif command -v apt >/dev/null 2>&1; then
  curl -fsSL https://deb.nodesource.com/setup_lts.x | sudo -E bash -
  sudo apt-get install -y nodejs
else
  # nvm 폴백
  curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.1/install.sh | bash
  export NVM_DIR="$HOME/.nvm"; \. "$NVM_DIR/nvm.sh"
  nvm install --lts
fi
```

설치 후 `node --version`, `npm --version`으로 확인.

---

## 4단계 — Claude Code 설치

```bash
npm install -g @anthropic-ai/claude-code
```

확인:
```bash
claude --version
```

> 권한 오류 시 (Mac/Linux): `sudo npm install -g @anthropic-ai/claude-code` 또는 `npm config set prefix ~/.npm-global` 후 재시도.

---

## 5단계 — 인증

```bash
claude
```

처음 실행하면 브라우저가 열린다. 사용자에게 안내:

> "브라우저가 열렸습니다. Anthropic 계정으로 로그인하면 자동으로 인증됩니다. 완료되면 터미널로 돌아오세요."

인증 완료 후 터미널에 `Welcome to Claude Code!` 메시지가 뜨면 성공.

---

## 6단계 — CLAUDE.md 생성 (Harness 적용)

작업 폴더를 사용자에게 묻거나, 기본값으로 `~/claude-projects/` 또는 `Documents\claude-projects\`를 만든다.

해당 폴더로 이동 후:

1. `templates/CLAUDE-master.md`를 베이스로 복사
2. 2단계에서 선택한 Harness 템플릿(`templates/harness-*.md`)의 내용을 결합
3. 사용자의 한 줄 자기소개를 받아 첫 문단에 삽입
4. 결과 파일을 `<프로젝트>/CLAUDE.md`로 저장

---

## 7단계 — RTK 세팅 (토큰 경량화)

`templates/RTK-config.md`의 가이드에 따라:

1. `~/.claude/settings.json`에 RTK 관련 hook 추가
2. 자동 압축 임계값 설정
3. 불필요한 컨텍스트 적재 방지 패턴 적용

상세 내용은 `templates/RTK-config.md` 참고.

---

## 8단계 — LLM WIKI 세팅 (토큰 경량화)

`templates/LLM-WIKI.md`의 가이드에 따라:

1. 프로젝트 폴더에 `wiki/` 디렉터리 생성
2. 자주 쓰는 지식을 wiki 파일로 분리
3. CLAUDE.md에 wiki 참조 규칙 추가 → 호출 시점에만 읽도록

상세 내용은 `templates/LLM-WIKI.md` 참고.

---

## 9단계 — 대표 MCP 선택 설치

사용자에게 묻는다:

> "마지막으로, 대표 MCP 2개 중 하나를 설치할게요. 어느 쪽이 좋을까요?"
>
> A. **Filesystem MCP** — 로컬 파일을 자유롭게 읽고 쓰는 도구. 프로젝트 폴더 밖의 파일도 다룰 수 있어요.
> B. **Playwright MCP** — 웹사이트를 자동으로 열고 정보를 가져오는 도구. 자료조사·콘텐츠 리서치에 유용해요.

선택에 따라:
- A → `mcp/install-filesystem.md` 가이드 실행
- B → `mcp/install-playwright.md` 가이드 실행

---

## 마무리 보고

설치 완료 후 사용자에게 보고:

```
✅ Claude Code 환경 설치 완료!

설치된 항목:
- Node.js [버전]
- Claude Code [버전]
- 도메인: [선택한 도메인]
- CLAUDE.md: [경로]
- RTK 세팅: 적용됨
- LLM WIKI: [경로]/wiki/
- MCP: [선택한 MCP]

이제 터미널에서 "claude"라고 치면 Claude Code가 시작됩니다.

추천 첫 명령어:
- /help     도움말
- /init     프로젝트 초기화
- /agents   사용 가능한 에이전트 목록
```

---

## 오류 대응

### Node.js 설치 실패
→ 사용자에게 https://nodejs.org/ko/download 직접 다운로드 안내
→ 또는 `cc-setup.ps1` / `cc-setup.sh` 실행 안내

### npm 권한 오류 (EACCES)
- Mac/Linux: `sudo` 또는 `npm config set prefix ~/.npm-global` + PATH 추가
- Windows: 관리자 권한 PowerShell로 재시도

### claude 명령어가 인식 안 됨
- 새 터미널 창을 열어서 다시 시도
- PATH 확인: `echo $PATH` 또는 `$env:Path`
- 글로벌 npm 경로 확인: `npm root -g`

### 인증 실패
- 브라우저에서 직접 https://claude.ai 로그인 후 재시도
- VPN 사용 중이면 끄기

### MCP 설치 실패
- `templates/RTK-config.md`의 troubleshooting 섹션 참고
- 또는 사용자에게 "이 단계는 건너뛰고 나머지부터 마무리할까요?" 묻기

---

## 절대 하지 말 것

- 사용자의 기존 `~/.claude/` 폴더를 **삭제하지 않는다** (백업만)
- 시스템 비밀번호를 묻지 않는다 (필요하면 사용자가 직접 sudo 입력하도록 안내)
- API 키를 코드에 하드코딩하지 않는다
- 사용자 동의 없이 외부 저장소에 코드를 푸시하지 않는다

---

## 진행 상황 보고 형식

매 단계마다 한 줄로:
```
[2/9] 도메인 선택 완료: 콘텐츠 크리에이터
[3/9] Node.js 22.11.0 설치 완료
[4/9] Claude Code 1.x.x 설치 완료
...
```
