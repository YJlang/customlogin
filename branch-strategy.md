# Git 브랜치 전략 가이드

## 🎯 브랜치 구조

```
master (메인 브랜치)
├── backend (백엔드 브랜치)
└── frontend (프론트엔드 브랜치)
```

## 📋 단계별 설정 방법

### 1. 현재 상태 확인
```bash
git status
git branch -a
```

### 2. 메인 브랜치에서 초기 커밋
```bash
# 현재 모든 파일을 메인 브랜치에 커밋
git add .
git commit -m "Initial commit: Spring Boot + React project structure"
```

### 3. 백엔드 브랜치 생성 및 설정
```bash
# 백엔드 브랜치 생성
git checkout -b backend

# 백엔드 관련 파일만 남기고 프론트엔드 제거
git rm -r frontend/
git commit -m "Backend branch: Spring Boot application only"

# 백엔드 관련 .gitignore 업데이트
echo "# Backend specific ignores" >> .gitignore
echo "frontend/" >> .gitignore
git add .gitignore
git commit -m "Update .gitignore for backend"
```

### 4. 프론트엔드 브랜치 생성 및 설정
```bash
# 메인 브랜치로 돌아가기
git checkout master

# 프론트엔드 브랜치 생성
git checkout -b frontend

# 백엔드 관련 파일 제거 (frontend 폴더만 남기기)
git rm -r src/
git rm build.gradle
git rm settings.gradle
git rm gradlew*
git rm -r gradle/
git rm -r build/
git rm -r .gradle/
git rm HELP.md

# 프론트엔드 관련 .gitignore 업데이트
echo "# Frontend specific ignores" > .gitignore
echo "node_modules/" >> .gitignore
echo "build/" >> .gitignore
echo "dist/" >> .gitignore
echo ".env" >> .gitignore
echo ".env.local" >> .gitignore
echo ".env.development.local" >> .gitignore
echo ".env.test.local" >> .gitignore
echo ".env.production.local" >> .gitignore
echo "npm-debug.log*" >> .gitignore
echo "yarn-debug.log*" >> .gitignore
echo "yarn-error.log*" >> .gitignore

git add .gitignore
git commit -m "Frontend branch: React application only"
```

### 5. 메인 브랜치 정리
```bash
# 메인 브랜치로 돌아가기
git checkout master

# 메인 브랜치는 프로젝트 개요만 유지
echo "# Login System Project" > README.md
echo "" >> README.md
echo "This repository contains both frontend and backend applications." >> README.md
echo "" >> README.md
echo "## Branches" >> README.md
echo "- \`master\`: Project overview and documentation" >> README.md
echo "- \`backend\`: Spring Boot backend application" >> README.md
echo "- \`frontend\`: React frontend application" >> README.md
echo "" >> README.md
echo "## Development Workflow" >> README.md
echo "1. Backend development: Work on \`backend\` branch" >> README.md
echo "2. Frontend development: Work on \`frontend\` branch" >> README.md
echo "3. Integration: Merge both branches to \`master\` when ready" >> README.md

git add README.md
git commit -m "Update master branch with project overview"
```

## 🔄 개발 워크플로우

### 백엔드 개발
```bash
git checkout backend
# 백엔드 코드 수정
git add .
git commit -m "Backend: Add new API endpoint"
git push origin backend
```

### 프론트엔드 개발
```bash
git checkout frontend
# 프론트엔드 코드 수정
git add .
git commit -m "Frontend: Add login form validation"
git push origin frontend
```

### 통합 (필요시)
```bash
git checkout master
git merge backend
git merge frontend
git push origin master
```

## 📁 각 브랜치의 파일 구조

### master 브랜치
```
/
├── README.md (프로젝트 개요)
└── .gitignore (공통 설정)
```

### backend 브랜치
```
/
├── src/ (Spring Boot 소스)
├── build.gradle
├── settings.gradle
├── gradlew*
├── gradle/
├── README.md (백엔드 문서)
└── .gitignore (백엔드 설정)
```

### frontend 브랜치
```
/
├── frontend/ (React 소스)
├── README.md (프론트엔드 문서)
└── .gitignore (프론트엔드 설정)
```

## ⚠️ 주의사항

1. **브랜치별 .gitignore**: 각 브랜치에 맞는 .gitignore 설정
2. **커밋 메시지**: 브랜치명을 포함한 명확한 커밋 메시지
3. **병합 전략**: 필요시에만 main 브랜치로 병합
4. **백업**: 중요한 변경사항은 반드시 백업

## 🚀 추천 명령어

### 브랜치 전환
```bash
git checkout backend    # 백엔드 작업
git checkout frontend   # 프론트엔드 작업
git checkout master     # 메인 브랜치
```

### 상태 확인
```bash
git branch -a           # 모든 브랜치 확인
git status              # 현재 상태 확인
git log --oneline       # 커밋 히스토리
``` 