# Claude Code 명령어 모음 (한국어)

> 자주 쓰는 슬래시 커맨드와 CLI 옵션. 막히면 `/help`부터.

## CLI 옵션 (터미널에서 직접 실행)

| 명령어 | 용도 |
|--------|------|
| `claude` | Claude Code 시작 (현재 폴더 기준) |
| `claude --resume` | 이전 세션 이어서 |
| `claude --version` | 버전 확인 |
| `claude --help` | 옵션 전체 도움말 |
| `claude mcp list` | 등록된 MCP 목록 |
| `claude mcp add <이름> -- <명령>` | MCP 추가 |
| `claude mcp remove <이름>` | MCP 제거 |

## 슬래시 커맨드 (Claude Code 안에서)

### 기본
| 명령어 | 용도 |
|--------|------|
| `/help` | 도움말 |
| `/clear` | 대화 초기화 |
| `/compact` | 컨텍스트 압축 |
| `/exit` | 종료 |
| `/init` | 현재 폴더에 CLAUDE.md 생성 |

### 프로젝트
| 명령어 | 용도 |
|--------|------|
| `/agents` | 사용 가능한 에이전트 목록 |
| `/mcp list` | MCP 상태 |
| `/cost` | 토큰 사용량·비용 |
| `/model` | 모델 변경 (Opus / Sonnet / Haiku) |
| `/config` | 설정 보기·변경 |

### 개발용
| 명령어 | 용도 |
|--------|------|
| `/review` | 변경사항 코드 리뷰 |
| `/security-review` | 보안 리뷰 |
| `/test` | 테스트 실행 |

> 커스텀 슬래시 커맨드는 `.claude/commands/` 폴더에 마크다운으로 추가할 수 있습니다.

## 단축키 (대화 입력 중)

| 키 | 동작 |
|---|------|
| `Esc` | 현재 응답 중단 |
| `Esc Esc` | 직전 메시지로 되돌리기 |
| `Shift+Enter` | 줄바꿈 (Enter는 전송) |
| `Ctrl+C` | 강제 종료 |
| `Ctrl+L` | 화면 정리 |

## 자주 쓰는 패턴

```
이 폴더 구조 보여줘
이 코드에서 [기능] 구현해줘
이 에러 원인 찾아줘
[파일명]을 [목적]에 맞게 수정해줘
변경사항 커밋해줘 (커밋 메시지 포함)
```

## 한국어 응답 고정

CLAUDE.md에 다음 한 줄을 추가하면 항상 한국어로 응답합니다:

```markdown
## 응답 언어
모든 응답은 한국어로 합니다. 코드와 명령어는 영문 그대로 둡니다.
```

## 더 자세한 정보

- 공식 문서: https://docs.anthropic.com/ko/docs/claude-code
- 한국어 입문 가이드: https://cc101.axwith.com
