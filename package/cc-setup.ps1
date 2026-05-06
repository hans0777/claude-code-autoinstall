# cc-setup.ps1 - Claude Code 복구 설치 스크립트 (Windows PowerShell)
# 사용법: powershell -ExecutionPolicy Bypass -File .\cc-setup.ps1

$ErrorActionPreference = "Stop"

function Say($m)  { Write-Host "[cc-setup] $m" -ForegroundColor Green }
function Warn($m) { Write-Host "[cc-setup] $m" -ForegroundColor Yellow }
function Err($m)  { Write-Host "[cc-setup] $m" -ForegroundColor Red }

Say "=== Claude Code 복구 설치 시작 ==="

# 1. Node.js 확인
$node = Get-Command node -ErrorAction SilentlyContinue
if ($node) {
  Say "Node.js 감지: $(node --version)"
} else {
  Warn "Node.js 미설치 - 설치를 시도합니다."
  $winget = Get-Command winget -ErrorAction SilentlyContinue
  if ($winget) {
    Say "winget으로 Node.js LTS 설치 중..."
    winget install OpenJS.NodeJS.LTS --accept-source-agreements --accept-package-agreements --silent
    Warn "설치 완료. 새 PowerShell 창을 열어 이 스크립트를 다시 실행하거나 'node --version'으로 확인하세요."
    exit 0
  } else {
    Warn "winget을 찾을 수 없습니다. 공식 다운로드 페이지를 엽니다."
    Start-Process "https://nodejs.org/ko/download"
    Err "Node.js LTS를 설치한 뒤 새 PowerShell 창을 열어 이 스크립트를 다시 실행해주세요."
    exit 1
  }
}

# 2. npm 확인
$npm = Get-Command npm -ErrorAction SilentlyContinue
if (-not $npm) {
  Err "npm을 찾을 수 없습니다. 새 PowerShell 창을 열고 다시 시도해주세요."
  exit 1
}
Say "npm 감지: $(npm --version)"

# 3. Claude Code 설치/업데이트
Say "Claude Code 설치/업데이트 중..."
try {
  npm install -g "@anthropic-ai/claude-code"
  Say "Claude Code 설치 성공"
} catch {
  Err "글로벌 설치 실패. 관리자 권한 PowerShell로 다시 시도해주세요."
  Err "  Win+X → Windows Terminal (관리자) → cc-setup.ps1 재실행"
  exit 1
}

# 4. claude 명령어 확인
$claude = Get-Command claude -ErrorAction SilentlyContinue
if ($claude) {
  try { $v = claude --version 2>$null } catch { $v = "installed" }
  Say "claude 명령어 확인: $v"
} else {
  Warn "claude 명령어를 찾을 수 없습니다. 새 PowerShell 창을 열어 다시 시도해주세요."
  $npmRoot = npm root -g
  Warn "글로벌 npm 경로: $npmRoot"
  Warn "이 경로의 상위 폴더가 PATH에 있는지 확인하세요."
}

# 5. .claude 디렉터리 준비
$claudeDir = Join-Path $env:USERPROFILE ".claude"
if (-not (Test-Path $claudeDir)) {
  New-Item -ItemType Directory -Path $claudeDir | Out-Null
}
$settingsPath = Join-Path $claudeDir "settings.json"
if (-not (Test-Path $settingsPath)) {
  Set-Content -Path $settingsPath -Value "{}" -Encoding UTF8
}

Say "=== 복구 설치 완료 ==="
Say "이제 'claude' 명령어를 실행하거나 Cowork로 돌아가서 이어서 진행하세요."
