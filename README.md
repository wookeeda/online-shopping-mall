# Online Shopping Mall - Monorepo

온라인 쇼핑몰 프로젝트의 pnpm workspace 기반 모노레포입니다.

## 프로젝트 구조

```
online-shopping-mall/
├── packages/
│   ├── web/          # Next.js 14 프론트엔드
│   ├── api/          # NestJS 백엔드
│   ├── shared/       # 공통 타입 정의 및 유틸리티
│   └── ui/           # 공통 UI 컴포넌트 라이브러리
├── pnpm-workspace.yaml
├── package.json
└── tsconfig.base.json
```

## 기술 스택

### Frontend (`@shop/web`)
- **Next.js 14** - React 프레임워크 (App Router)
- **TypeScript** - 타입 안전성
- **Tailwind CSS** - 스타일링
- **Zustand** - 상태 관리
- **React Query** - 서버 상태 관리

### Backend (`@shop/api`)
- **NestJS** - Node.js 프레임워크
- **TypeScript** - 타입 안전성
- **TypeORM** - ORM
- **PostgreSQL** - 주 데이터베이스
- **Redis** - 캐싱 및 세션

### Shared (`@shop/shared`)
- 공통 타입 정의 (User, Product, Order, etc.)
- Zod 스키마 검증
- 유틸리티 함수

### UI (`@shop/ui`)
- 재사용 가능한 React 컴포넌트
- Button, Card, Input, Badge 등

## 시작하기

### 사전 요구사항

- Node.js >= 20.0.0
- pnpm >= 8.0.0
- PostgreSQL >= 14
- Redis >= 7

### 설치

```bash
# pnpm 설치 (없는 경우)
npm install -g pnpm

# 의존성 설치
pnpm install
```

### 환경 변수 설정

```bash
# 루트 디렉토리에 .env 파일 생성
cp .env.example .env

# 각 패키지의 .env 파일 생성
cp packages/web/.env.example packages/web/.env.local
cp packages/api/.env.example packages/api/.env
```

### 개발 서버 실행

```bash
# 모든 패키지 동시 실행
pnpm dev

# 특정 패키지만 실행
pnpm dev:web    # Frontend만 실행
pnpm dev:api    # Backend만 실행
```

- Frontend: http://localhost:3000
- Backend API: http://localhost:3001/api

## 스크립트

### 개발

```bash
pnpm dev              # 모든 패키지 개발 모드 실행
pnpm dev:web          # Frontend 개발 모드
pnpm dev:api          # Backend 개발 모드
```

### 빌드

```bash
pnpm build            # 모든 패키지 빌드
pnpm build:web        # Frontend 빌드
pnpm build:api        # Backend 빌드
```

### 테스트

```bash
pnpm test             # 모든 패키지 테스트
pnpm test:watch       # 테스트 watch 모드
```

### 코드 품질

```bash
pnpm lint             # 모든 패키지 린트
pnpm lint:fix         # 린트 자동 수정
pnpm type-check       # 타입 체크
pnpm format           # Prettier 포맷팅
pnpm format:check     # 포맷팅 체크
```

### 정리

```bash
pnpm clean            # 빌드 결과물 및 node_modules 삭제
```

## 패키지 간 의존성

```mermaid
graph TB
    WEB[web<br/>Next.js Frontend]
    API[api<br/>NestJS Backend]
    SHARED[shared<br/>Types & Utils]
    UI[ui<br/>Components]

    WEB --> SHARED
    WEB --> UI
    API --> SHARED

    style WEB fill:#61DAFB
    style API fill:#E0234E
    style SHARED fill:#3178C6
    style UI fill:#FF6B6B
```

- `@shop/web`: `@shop/shared`, `@shop/ui` 의존
- `@shop/api`: `@shop/shared` 의존
- `@shop/shared`: 독립적 (의존성 없음)
- `@shop/ui`: 독립적 (의존성 없음)

## 개발 가이드

### 새로운 공통 타입 추가

1. `packages/shared/src/types/` 에 타입 파일 생성
2. `packages/shared/src/index.ts` 에서 export
3. Frontend와 Backend에서 import하여 사용

```typescript
// packages/shared/src/types/example.types.ts
export interface Example {
  id: string;
  name: string;
}

// packages/shared/src/index.ts
export * from './types/example.types';

// packages/web 또는 packages/api에서 사용
import { Example } from '@shop/shared';
```

### 새로운 UI 컴포넌트 추가

1. `packages/ui/src/components/` 에 컴포넌트 생성
2. `packages/ui/src/index.ts` 에서 export
3. Frontend에서 import하여 사용

```typescript
// packages/ui/src/components/NewComponent.tsx
export const NewComponent = () => {
  return <div>New Component</div>;
};

// packages/ui/src/index.ts
export { NewComponent } from './components/NewComponent';

// packages/web에서 사용
import { NewComponent } from '@shop/ui';
```

## Docker 지원

### 개발 환경

```bash
docker-compose -f docker-compose.dev.yml up
```

### 프로덕션 환경

```bash
docker-compose up
```

## 데이터베이스 마이그레이션

```bash
# 마이그레이션 생성
cd packages/api
pnpm migration:generate -- -n MigrationName

# 마이그레이션 실행
pnpm migration:run

# 마이그레이션 롤백
pnpm migration:revert
```

## API 문서

백엔드 서버 실행 후 다음 URL에서 API 문서 확인:

- Swagger: http://localhost:3001/api/docs

## 배포

### Vercel (Frontend)

```bash
cd packages/web
vercel deploy
```

### Docker + Kubernetes (Backend)

```bash
# Docker 이미지 빌드
docker build -t shop-api:latest -f packages/api/Dockerfile .

# Kubernetes 배포
kubectl apply -f k8s/
```

## 트러블슈팅

### pnpm install 실패

```bash
# pnpm 캐시 클리어
pnpm store prune

# node_modules 삭제 후 재설치
pnpm clean
pnpm install
```

### TypeScript 에러

```bash
# 타입 체크
pnpm type-check

# tsconfig 캐시 삭제
find . -name "*.tsbuildinfo" -delete
```

### 포트 충돌

```bash
# 사용 중인 포트 확인
lsof -i :3000
lsof -i :3001

# 프로세스 종료
kill -9 <PID>
```

## 기여하기

1. Feature 브랜치 생성 (`git checkout -b feature/amazing-feature`)
2. 변경사항 커밋 (`git commit -m 'feat: add amazing feature'`)
3. 브랜치 푸시 (`git push origin feature/amazing-feature`)
4. Pull Request 생성

## 라이센스

MIT License

## 문의

프로젝트 관련 문의사항은 이슈를 등록해주세요.
