# MCP 설치 가이드 — Playwright

> 웹사이트를 자동으로 열고 정보를 가져오는 도구. 자료조사·콘텐츠 리서치에 강력합니다.
> 출처: 공식 — `@playwright/mcp`

## 무엇이 되나요?

- 웹페이지 열기·스크롤·클릭·폼 작성을 Claude가 직접 수행
- 페이지 텍스트·이미지·스크린샷 추출
- 로그인이 필요한 페이지 자동 탐색 (사용자가 로그인 후 세션 재사용)
- 예: 트렌드 키워드 자동 수집, 경쟁사 가격 모니터링, 양식 자동 작성

## 설치

### 1. Playwright 브라우저 설치 (최초 1회)

```bash
npx playwright install chromium
```

> 약 200MB의 Chromium 브라우저를 다운로드합니다.

### 2. Claude Code MCP 등록

```bash
claude mcp add playwright -- npx -y @playwright/mcp@latest
```

### Windows (PowerShell)

```powershell
claude mcp add playwright -- npx -y `@playwright/mcp`@latest
```

### 3. 동작 확인

```bash
claude
> /mcp list
```

`playwright`가 활성으로 표시되면 성공.

테스트:
```
/네이버 메인 페이지를 열어서 가장 위에 있는 뉴스 제목 5개만 가져와줘
```

---

## 자주 쓰는 활용 예

- **트렌드 수집**: "구글 트렌드에서 [키워드] 최근 30일 검색량 그래프 가져와줘"
- **경쟁사 조사**: "[경쟁사 URL]에 들어가서 가격표·후기 5개 정리해줘"
- **자료 수집**: "[블로그 URL]의 글을 마크다운으로 저장해줘"
- **양식 자동화**: "구글 폼 [URL]에 이 데이터로 응답 입력해줘"

---

## 안전 규칙

- 웹사이트 이용약관 위반 행위 금지 (대량 크롤링·로그인 우회)
- robots.txt 존중
- CAPTCHA 우회 시도 금지
- 결제·계정 변경 같은 작업은 반드시 사용자 확인 후 진행

## 제거

```bash
claude mcp remove playwright
```

## 트러블슈팅

**Q. 브라우저가 안 열려요.**
→ `npx playwright install chromium` 다시 실행.

**Q. 페이지 로딩이 너무 느려요.**
→ 헤드리스 모드 활성화 (기본값). 또는 네트워크가 느린지 확인.

**Q. 봇 감지에 걸려요.**
→ 일부 사이트는 자동화 트래픽을 차단합니다. 해당 사이트는 사용자가 직접 열고 결과만 복붙으로 전달하는 방식 권장.

**Q. 로그인이 필요한 페이지를 못 봐요.**
→ Cowork에 "내가 직접 로그인할 테니까 페이지 열어줘" 라고 요청 → 사용자가 로그인 → 세션이 유지된 상태로 작업 진행.
