# 로그인 시스템 (Spring Boot + React)

Spring Boot 백엔드와 React 프론트엔드로 구성된 로그인/회원가입 시스템입니다.

## 프로젝트 구조

```
logintest/
├── src/                          # Spring Boot 백엔드
│   ├── main/java/com/example/logintest/
│   │   ├── config/
│   │   │   ├── JwtUtil.java      # JWT 토큰 관리
│   │   │   └── WebConfig.java    # CORS 설정
│   │   ├── controller/
│   │   │   └── AuthController.java # 인증 API 컨트롤러
│   │   ├── domain/
│   │   │   └── User.java         # 사용자 엔티티
│   │   ├── dto/
│   │   │   ├── LoginRequestDTO.java
│   │   │   └── RegisterRequestDTO.java
│   │   ├── repository/
│   │   │   └── UserRepository.java
│   │   ├── service/
│   │   │   └── UserService.java  # 비즈니스 로직
│   │   └── LogintestApplication.java
│   └── resources/
│       └── application.properties
├── frontend/                     # React 프론트엔드
│   ├── src/
│   │   ├── components/
│   │   │   ├── Login.js
│   │   │   ├── Register.js
│   │   │   └── Dashboard.js
│   │   ├── services/
│   │   │   └── api.js
│   │   ├── App.js
│   │   ├── index.js
│   │   └── index.css
│   ├── public/
│   │   └── index.html
│   ├── package.json
│   ├── start.bat
│   └── README.md
├── build.gradle
└── README.md
```

## 기술 스택

### 백엔드 (Spring Boot)
- Spring Boot 3.5.4
- Spring Data JPA
- MySQL
- JWT (JSON Web Token)
- BCrypt 암호화
- Lombok

### 프론트엔드 (React)
- React 18.2.0
- Axios (HTTP 클라이언트)
- CSS3 (모던 스타일링)

## 설치 및 실행

### 1. 백엔드 실행

#### MySQL 설정
1. MySQL 서버가 실행 중인지 확인
2. `login_test` 데이터베이스 생성
3. `application.properties`에서 데이터베이스 연결 정보 확인

#### Spring Boot 실행
```bash
# 프로젝트 루트 디렉토리에서
./gradlew bootRun
```

또는 IDE에서 `LogintestApplication.java` 실행

백엔드는 `http://localhost:8080`에서 실행됩니다.

### 2. 프론트엔드 실행

#### Windows
```bash
cd frontend
start.bat
```

#### macOS/Linux
```bash
cd frontend
npm install
npm start
```

프론트엔드는 `http://localhost:3000`에서 실행됩니다.

## API 엔드포인트

### 회원가입
- **URL**: `POST /auth/register`
- **Request Body**:
  ```json
  {
    "username": "사용자아이디",
    "password": "비밀번호"
  }
  ```
- **Response**: 성공 메시지 또는 에러 메시지

### 로그인
- **URL**: `POST /auth/login`
- **Request Body**:
  ```json
  {
    "username": "사용자아이디",
    "password": "비밀번호"
  }
  ```
- **Response**: JWT 토큰 또는 에러 메시지

## 주요 기능

### 백엔드
- 사용자 회원가입 (BCrypt 암호화)
- 사용자 로그인 (JWT 토큰 발급)
- JWT 토큰 검증
- MySQL 데이터베이스 연동
- CORS 설정

### 프론트엔드
- 반응형 로그인/회원가입 폼
- JWT 토큰 기반 인증
- 로그인 상태 유지
- 사용자 대시보드
- 모던 UI/UX 디자인

## 보안 기능

1. **비밀번호 암호화**: BCrypt 알고리즘 사용
2. **JWT 토큰**: 24시간 유효한 토큰 발급
3. **CORS 설정**: 프론트엔드 도메인만 허용
4. **입력 검증**: 클라이언트/서버 양쪽에서 검증

## 개발 환경

- **Java**: 21
- **Node.js**: 16 이상
- **MySQL**: 8.0 이상
- **브라우저**: Chrome, Firefox, Safari, Edge

## 문제 해결

### 일반적인 문제들

1. **CORS 에러**: 백엔드 서버가 실행 중인지 확인
2. **데이터베이스 연결 실패**: MySQL 서버 상태 및 연결 정보 확인
3. **포트 충돌**: 8080(백엔드), 3000(프론트엔드) 포트 사용 가능 여부 확인

### 로그 확인
- 백엔드: 콘솔 또는 IDE 로그
- 프론트엔드: 브라우저 개발자 도구 콘솔 