# 뷰포트 크기 확인기

간단한 정적 페이지로 접속한 기기의 뷰포트 가로×세로를 표시합니다.

사용법:

1. 로컬에서 확인

```powershell
# 파일이 있는 폴더로 이동
Start-Process index.html
```

2. GitHub Pages로 배포 (Git 및 GitHub CLI 필요)

```powershell
# 1) gh에 로그인 (처음에만)
gh auth login

# 2) 배포 스크립트 실행
# 리포지토리 이름은 'owner/repo' 또는 'repo' 형식
.\deploy.ps1 -RepoName "your-username/viewport-size"
```

이 스크립트는 리포지토리를 생성하고 `gh-pages` 브랜치에 `index.html`을 푸시해 GitHub Pages로 배포합니다.