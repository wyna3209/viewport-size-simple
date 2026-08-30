Param(
  [string]$RepoName
)

function Abort($msg){ Write-Host $msg -ForegroundColor Red; exit 1 }

if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
  Abort 'GitHub CLI(gh)가 설치되어 있어야 합니다: https://github.com/cli/cli'
}

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
  Abort 'Git이 설치되어 있어야 합니다.'
}

if (-not (Test-Path .git)) {
  git init
}

git add -A
try{ git commit -m "Initial commit" } catch { }

if (-not $RepoName) {
  $RepoName = Read-Host '생성할 리포지토리 이름을 입력하세요 (owner/repo 또는 repo)'
}

gh repo create $RepoName --public --source=. --remote=origin --push --confirm

# Create a project Pages branch (gh-pages) with only the static files (index.html).
git checkout --orphan gh-pages
git rm -rf . 2>$null
git clean -fdx 2>$null
git reset --hard
git add index.html
git commit -m "Publish site"
git push -u origin gh-pages --force

git checkout main 2>$null
Write-Host "배포 완료: https://<your-username>.github.io/<repo>/ (잠시 후 활성화됩니다)" -ForegroundColor Green
