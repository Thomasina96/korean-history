@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo ========================================================
echo   🇰🇷 조선 후기 통합 학습 웹앱 - Git 자동 배포 실행기
echo ========================================================
echo.

git rev-parse --is-inside-work-tree >nul 2>&1
if errorlevel 1 (
    echo [1/4] Git 저장소를 초기화합니다...
    git init -b main
)

git remote get-url origin >nul 2>&1
if errorlevel 1 (
    echo [설정] 연결된 GitHub 원격 저장소(origin)가 아직 없습니다.
    echo 예: https://github.com/Thomasina96/korean-history.git
    set /p REPO_URL="GitHub 저장소 주소를 입력해 주세요: "
    if not "%REPO_URL%"=="" (
        git remote add origin "%REPO_URL%"
    ) else (
        echo 저장소 주소가 입력되지 않아 종료합니다.
        pause
        exit /b 1
    )
)

echo.
echo [2/4] 변경된 파일(index.html 등)을 스테이징합니다...
git add -A

echo [3/4] 커밋을 생성합니다...
git commit -m "Deploy: 조선 후기 통합 학습 웹앱 업데이트 (%date% %time%)"

echo [4/4] GitHub(main 브랜치)로 푸시하여 GitHub Pages 자동 배포를 시작합니다...
git branch -M main
git push -u origin main

echo.
echo ========================================================
echo   ✅ 푸시 완료! GitHub Actions가 자동으로 웹사이트를 배포합니다.
echo   (GitHub 저장소 Settings -^> Pages -^> Source를 'GitHub Actions'로 설정하세요)
echo ========================================================
pause
