#!/usr/bin/env bash
# cc-setup.sh — Claude Code 복구 설치 스크립트 (Mac / Linux / WSL)
# 사용법: bash cc-setup.sh
set -e

GREEN='\033[0;32m'; RED='\033[0;31m'; YELLOW='\033[1;33m'; NC='\033[0m'
say() { echo -e "${GREEN}[cc-setup]${NC} $1"; }
warn() { echo -e "${YELLOW}[cc-setup]${NC} $1"; }
err() { echo -e "${RED}[cc-setup]${NC} $1"; }

say "=== Claude Code 복구 설치 시작 ==="

# 1. Node.js 확인
if command -v node >/dev/null 2>&1; then
  say "Node.js 감지: $(node --version)"
else
  warn "Node.js 미설치 — 설치를 시도합니다."
  if command -v brew >/dev/null 2>&1; then
    brew install node
  elif command -v apt-get >/dev/null 2>&1; then
    curl -fsSL https://deb.nodesource.com/setup_lts.x | sudo -E bash -
    sudo apt-get install -y nodejs
  elif command -v dnf >/dev/null 2>&1; then
    sudo dnf install -y nodejs npm
  else
    warn "패키지 매니저를 찾지 못했습니다. nvm으로 시도합니다."
    if [ ! -d "$HOME/.nvm" ]; then
      curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.1/install.sh | bash
    fi
    export NVM_DIR="$HOME/.nvm"
    [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
    nvm install --lts
    nvm use --lts
  fi
fi

# 2. npm 확인
if ! command -v npm >/dev/null 2>&1; then
  err "npm을 찾을 수 없습니다. 새 터미널을 열고 다시 시도해주세요."
  exit 1
fi
say "npm 감지: $(npm --version)"

# 3. npm 권한 폴백 (글로벌 폴더 user-level 설정)
if ! npm root -g 2>/dev/null | grep -q "$HOME"; then
  warn "npm 글로벌 경로 권한 이슈 가능성. 사용자 폴더로 재설정합니다."
  mkdir -p "$HOME/.npm-global"
  npm config set prefix "$HOME/.npm-global"
  case ":$PATH:" in
    *":$HOME/.npm-global/bin:"*) ;;
    *)
      echo 'export PATH="$HOME/.npm-global/bin:$PATH"' >> "$HOME/.bashrc"
      echo 'export PATH="$HOME/.npm-global/bin:$PATH"' >> "$HOME/.zshrc" 2>/dev/null || true
      export PATH="$HOME/.npm-global/bin:$PATH"
      ;;
  esac
fi

# 4. Claude Code 설치/업데이트
say "Claude Code 설치/업데이트 중..."
if npm install -g @anthropic-ai/claude-code; then
  say "Claude Code 설치 성공"
else
  err "글로벌 설치 실패. sudo로 재시도합니다."
  sudo npm install -g @anthropic-ai/claude-code
fi

# 5. 확인
if command -v claude >/dev/null 2>&1; then
  say "claude 명령어 확인: $(claude --version 2>/dev/null || echo 'installed')"
else
  warn "claude 명령어를 찾을 수 없습니다. 새 터미널을 열고 다시 시도해주세요."
  warn "그래도 안 되면 'npm root -g' 출력 폴더의 .bin 경로를 PATH에 추가하세요."
fi

# 6. .claude 디렉터리 준비
mkdir -p "$HOME/.claude"
[ -f "$HOME/.claude/settings.json" ] || echo '{}' > "$HOME/.claude/settings.json"

say "=== 복구 설치 완료 ==="
say "이제 'claude' 명령어를 실행하거나 Cowork로 돌아가서 이어서 진행하세요."
