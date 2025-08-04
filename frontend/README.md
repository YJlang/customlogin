# 로그인 시스템 프론트엔드

Spring Boot 백엔드와 연동되는 React 기반 로그인/회원가입 시스템입니다.

## 기능

- 사용자 회원가입
- 사용자 로그인
- JWT 토큰 기반 인증
- 로그아웃
- 반응형 UI 디자인

## 기술 스택

- React 18.2.0
- Axios (HTTP 클라이언트)
- CSS3 (모던 스타일링)

## 설치 및 실행

### 1. 의존성 설치
```bash
cd frontend
npm install
```

### 2. 개발 서버 실행
```bash
npm start
```

애플리케이션이 `http://localhost:3000`에서 실행됩니다.

### 3. 빌드
```bash
npm run build
```

## 백엔드 연동

이 프론트엔드는 다음 백엔드 API와 연동됩니다:

- **회원가입**: `POST /auth/register`
- **로그인**: `POST /auth/login`

백엔드 서버는 `http://localhost:8080`에서 실행되어야 합니다.

## 프로젝트 구조

```
frontend/
├── public/
│   └── index.html
├── src/
│   ├── components/
│   │   ├── Login.js          # 로그인 컴포넌트
│   │   ├── Register.js       # 회원가입 컴포넌트
│   │   └── Dashboard.js      # 대시보드 컴포넌트
│   ├── services/
│   │   └── api.js           # API 통신 서비스
│   ├── App.js               # 메인 앱 컴포넌트
│   ├── index.js             # 앱 진입점
│   └── index.css            # 전역 스타일
├── package.json
└── README.md
```

## 주요 기능 설명

### 1. 인증 시스템
- JWT 토큰을 로컬 스토리지에 저장
- 자동 토큰 갱신 및 만료 처리
- 로그인 상태 유지

### 2. 폼 검증
- 회원가입 시 비밀번호 확인
- 최소 길이 검증 (아이디 3자, 비밀번호 6자)
- 실시간 에러 메시지 표시

### 3. UI/UX
- 모던하고 반응형 디자인
- 로딩 상태 표시
- 성공/에러 메시지 표시
- 부드러운 전환 애니메이션

## 환경 설정

프로젝트는 `package.json`의 `proxy` 설정을 통해 백엔드와 연동됩니다:

```json
{
  "proxy": "http://localhost:8080"
}
```

## 주의사항

1. 백엔드 서버가 실행 중이어야 합니다.
2. MySQL 데이터베이스가 설정되어 있어야 합니다.
3. CORS 설정이 백엔드에서 적절히 구성되어 있어야 합니다. 