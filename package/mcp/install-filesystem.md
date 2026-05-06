# MCP 설치 가이드 — Filesystem

> 로컬 파일을 자유롭게 읽고 쓰는 도구. 프로젝트 폴더 밖의 파일도 다룰 수 있습니다.
> 출처: 공식 — `@modelcontextprotocol/server-filesystem`

## 무엇이 되나요?

- 사용자가 지정한 폴더(들) 안에서 파일·폴더 읽기·쓰기·이동·삭제
- Claude Code가 기본적으로 작업 폴더만 다루는 제약을 확장
- 예: 바탕화면, 다운로드 폴더, 다른 프로젝트 폴더를 함께 다루기

## 설치

### 1. Claude Code MCP 등록

```bash
# 사용자가 자주 쓰는 폴더 1~3개를 허용 폴더로 지정
# 예: 바탕화면, Documents, 프로젝트 폴더
claude mcp add filesystem \
  -- npx -y @modelcontextprotocol/server-filesystem \
  "$HOME/Desktop" "$HOME/Documents"
```

### Windows (PowerShell)

```powershell
claude mcp add filesystem -- npx -y `@modelcontextprotocol/server-filesystem `
  "$env:USERPROFILE\Desktop" "$env:USERPROFILE\Documents"
```

> Cowork는 사용자에게 어느 폴더를 허용할지 묻고, 안전한 기본값(바탕화면 + Documents)을 제안합니다.

### 2. 동작 확인

```bash
claude
> /mcp list
```

`filesystem`이 활성으로 표시되면 성공.

테스트:
```
/이 디렉터리에 어떤 파일이 있어?
```

---

## 안전 규칙

- **시스템 폴더(`/etc`, `C:\Windows` 등) 절대 추가 금지**
- 비밀키·인증서가 있는 폴더(`~/.ssh`, `.env`)는 추가하지 않기
- 의심스러운 경로 추가는 사용자에게 한 번 더 확인

## 제거

```bash
claude mcp remove filesystem
```

## 트러블슈팅

**Q. `npx` 명령어를 못 찾는다고 나와요.**
→ Node.js가 제대로 설치됐는지 확인 (`node --version`).

**Q. 파일을 못 읽는다고 해요.**
→ 추가한 폴더 경로에 정말 파일이 있는지 확인. 경로에 한글·공백이 있으면 따옴표로 감싸기.

**Q. 권한 오류가 나요.**
→ Mac: 시스템 설정 → 개인정보 보호 → 파일 및 폴더 접근에서 터미널/Claude 허용.
→ Windows: 해당 폴더 우클릭 → 속성 → 보안에서 권한 확인.
