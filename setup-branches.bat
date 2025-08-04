@echo off
echo ========================================
echo Git 브랜치 설정 자동화 스크립트
echo ========================================
echo.

echo 1. 현재 Git 상태 확인...
git status
echo.

echo 2. 메인 브랜치에 초기 커밋...
git add .
git commit -m "Initial commit: Spring Boot + React project structure"
echo.

echo 3. 백엔드 브랜치 생성...
git checkout -b backend
echo.

echo 4. 백엔드 브랜치에서 프론트엔드 폴더 제거...
git rm -r frontend/
git commit -m "Backend branch: Spring Boot application only"
echo.

echo 5. 백엔드 .gitignore 업데이트...
echo # Backend specific ignores >> .gitignore
echo frontend/ >> .gitignore
git add .gitignore
git commit -m "Update .gitignore for backend"
echo.

echo 6. 메인 브랜치로 돌아가기...
git checkout master
echo.

echo 7. 프론트엔드 브랜치 생성...
git checkout -b frontend
echo.

echo 8. 프론트엔드 브랜치에서 백엔드 파일들 제거...
git rm -r src/
git rm build.gradle
git rm settings.gradle
git rm gradlew*
git rm -r gradle/
git rm -r build/
git rm -r .gradle/
git rm HELP.md
echo.

echo 9. 프론트엔드 .gitignore 생성...
echo # Frontend specific ignores > .gitignore
echo node_modules/ >> .gitignore
echo build/ >> .gitignore
echo dist/ >> .gitignore
echo .env >> .gitignore
echo .env.local >> .gitignore
echo .env.development.local >> .gitignore
echo .env.test.local >> .gitignore
echo .env.production.local >> .gitignore
echo npm-debug.log* >> .gitignore
echo yarn-debug.log* >> .gitignore
echo yarn-error.log* >> .gitignore
git add .gitignore
git commit -m "Frontend branch: React application only"
echo.

echo 10. 메인 브랜치로 돌아가서 README 업데이트...
git checkout master
echo # Login System Project > README.md
echo. >> README.md
echo This repository contains both frontend and backend applications. >> README.md
echo. >> README.md
echo ## Branches >> README.md
echo - `master`: Project overview and documentation >> README.md
echo - `backend`: Spring Boot backend application >> README.md
echo - `frontend`: React frontend application >> README.md
echo. >> README.md
echo ## Development Workflow >> README.md
echo 1. Backend development: Work on `backend` branch >> README.md
echo 2. Frontend development: Work on `frontend` branch >> README.md
echo 3. Integration: Merge both branches to `master` when ready >> README.md
git add README.md
git commit -m "Update master branch with project overview"
echo.

echo 11. 브랜치 설정 완료!
echo.
echo ========================================
echo 설정된 브랜치:
git branch -a
echo ========================================
echo.
echo 사용법:
echo - 백엔드 작업: git checkout backend
echo - 프론트엔드 작업: git checkout frontend
echo - 메인 브랜치: git checkout master
echo.
echo 브랜치 설정이 완료되었습니다!
pause 