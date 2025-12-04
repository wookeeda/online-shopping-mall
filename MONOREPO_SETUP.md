# pnpm Workspace 모노레포 설정 가이드

## 모노레포 구조 개요

```
online-shopping-mall/
├── packages/
│   ├── web/              # @shop/web - Next.js 14 Frontend
│   ├── api/              # @shop/api - NestJS Backend
│   ├── shared/           # @shop/shared - 공통 타입 & 유틸
│   └── ui/               # @shop/ui - 공통 UI 컴포넌트
├── pnpm-workspace.yaml   # Workspace 설정
├── package.json          # Root 패키지
├── tsconfig.base.json    # 공통 TypeScript 설정
├── .prettierrc           # Prettier 설정
├── .eslintrc.js          # ESLint 설정
└── .gitignore
```

## pnpm Workspace 설정

### 1. pnpm-workspace.yaml

```yaml
packages:
  - 'packages/*'
```

모든 `packages/` 하위 디렉토리를 workspace 패키지로 인식합니다.

### 2. Root package.json

```json
{
  "name": "online-shopping-mall",
  "private": true,
  "packageManager": "pnpm@8.15.1",
  "scripts": {
    "dev": "pnpm --parallel --stream dev",
    "build": "pnpm --recursive --stream build"
  }
}
```

**주요 플래그:**
- `--parallel`: 패키지들을 병렬로 실행
- `--stream`: 실시간 로그 출력
- `--recursive`: 모든 workspace 패키지에 적용
- `--filter <package>`: 특정 패키지만 실행

## 패키지 구성

### 1. @shop/web (Next.js Frontend)

```json
{
  "name": "@shop/web",
  "dependencies": {
    "@shop/shared": "workspace:*",
    "@shop/ui": "workspace:*",
    "next": "14.1.0",
    "react": "^18.2.0"
  }
}
```

**workspace:*** 프로토콜:**
- 로컬 workspace 패키지를 참조
- pnpm이 심볼릭 링크로 연결
- 실시간 변경사항 반영

### 2. @shop/api (NestJS Backend)

```json
{
  "name": "@shop/api",
  "dependencies": {
    "@shop/shared": "workspace:*",
    "@nestjs/common": "^10.3.0"
  }
}
```

### 3. @shop/shared (공통 라이브러리)

```json
{
  "name": "@shop/shared",
  "main": "./src/index.ts",
  "types": "./src/index.ts"
}
```

**특징:**
- 빌드 없이 TypeScript 소스 직접 참조
- 모든 패키지에서 타입 안전하게 공유

### 4. @shop/ui (UI 컴포넌트)

```json
{
  "name": "@shop/ui",
  "main": "./src/index.ts",
  "peerDependencies": {
    "react": "^18.2.0"
  }
}
```

## TypeScript 설정

### tsconfig.base.json (공통 설정)

```json
{
  "compilerOptions": {
    "strict": true,
    "esModuleInterop": true,
    "skipLibCheck": true,
    "forceConsistentCasingInFileNames": true
  }
}
```

### packages/web/tsconfig.json

```json
{
  "extends": "../../tsconfig.base.json",
  "compilerOptions": {
    "paths": {
      "@shop/shared": ["../shared/src"],
      "@shop/ui": ["../ui/src"]
    }
  }
}
```

**paths 설정:**
- IDE에서 workspace 패키지로 바로 이동
- 타입 체크 및 자동완성 지원

## 의존성 관리

### 의존성 설치

```bash
# Root에 개발 의존성 설치 (전체 프로젝트)
pnpm add -D -w typescript prettier eslint

# 특정 패키지에 의존성 설치
pnpm --filter @shop/web add axios
pnpm --filter @shop/api add @nestjs/typeorm

# Workspace 패키지 간 의존성 추가
pnpm --filter @shop/web add @shop/shared@workspace:*
```

### 의존성 구조

```mermaid
graph TB
    ROOT[Root<br/>typescript, eslint, prettier]

    subgraph "Packages"
        WEB[@shop/web<br/>next, react]
        API[@shop/api<br/>@nestjs/common]
        SHARED[@shop/shared<br/>zod]
        UI[@shop/ui<br/>react]
    end

    ROOT -.-> WEB
    ROOT -.-> API
    ROOT -.-> SHARED
    ROOT -.-> UI

    WEB --> SHARED
    WEB --> UI
    API --> SHARED

    style ROOT fill:#FFE4B5
    style SHARED fill:#E6F3FF
    style UI fill:#FFE6E6
```

## 스크립트 실행 패턴

### 1. 모든 패키지에서 실행

```bash
# 모든 패키지의 dev 스크립트 병렬 실행
pnpm --parallel dev

# 모든 패키지 빌드 (의존성 순서 자동 처리)
pnpm --recursive build
```

### 2. 특정 패키지만 실행

```bash
# Frontend만 실행
pnpm --filter @shop/web dev

# Backend만 실행
pnpm --filter @shop/api dev

# 여러 패키지 동시 실행
pnpm --filter "@shop/web" --filter "@shop/api" dev
```

### 3. 의존성 포함 실행

```bash
# web과 그 의존성 모두 빌드
pnpm --filter @shop/web... build

# web에 의존하는 모든 패키지 실행
pnpm --filter ...@shop/web dev
```

## 개발 워크플로우

### 1. 초기 설정

```bash
# 1. pnpm 설치
npm install -g pnpm

# 2. 프로젝트 클론
git clone <repository>
cd online-shopping-mall

# 3. 모든 의존성 설치
pnpm install

# 4. 환경 변수 설정
cp .env.example .env
```

### 2. 개발 시작

```bash
# 모든 서비스 동시 실행
pnpm dev

# 또는 개별 실행
pnpm dev:web    # http://localhost:3000
pnpm dev:api    # http://localhost:3001
```

### 3. 코드 작성

**Frontend (packages/web):**
```typescript
// 공통 타입 사용
import { Product, User } from '@shop/shared';

// 공통 UI 컴포넌트 사용
import { Button, Card } from '@shop/ui';

export default function ProductPage() {
  const product: Product = {
    id: '1',
    name: 'Product',
    price: 10000,
    // ...
  };

  return (
    <Card>
      <h1>{product.name}</h1>
      <Button>구매하기</Button>
    </Card>
  );
}
```

**Backend (packages/api):**
```typescript
import { Product } from '@shop/shared';

@Controller('products')
export class ProductsController {
  @Get()
  findAll(): Product[] {
    // 공통 타입 사용으로 타입 안정성 보장
    return [];
  }
}
```

### 4. 공통 코드 추가

**새로운 타입 추가 (packages/shared):**
```typescript
// packages/shared/src/types/category.types.ts
export interface Category {
  id: string;
  name: string;
}

// packages/shared/src/index.ts
export * from './types/category.types';
```

변경사항이 즉시 web과 api에 반영됩니다!

**새로운 UI 컴포넌트 추가 (packages/ui):**
```typescript
// packages/ui/src/components/Modal.tsx
export const Modal = ({ children }) => {
  return <div className="modal">{children}</div>;
};

// packages/ui/src/index.ts
export { Modal } from './components/Modal';
```

web에서 즉시 사용 가능합니다!

## 모노레포의 장점

### 1. 코드 재사용

```typescript
// 한 곳에서 정의
// packages/shared/src/types/user.types.ts
export interface User {
  id: string;
  email: string;
  name: string;
}

// Frontend와 Backend 모두에서 사용
import { User } from '@shop/shared';
```

### 2. 일관된 개발 환경

```bash
# 모든 패키지에 동일한 설정 적용
- TypeScript 버전
- ESLint 규칙
- Prettier 포맷
- Git hooks
```

### 3. 원자적 커밋

```bash
# Frontend와 Backend 변경사항을 하나의 커밋으로
git commit -m "feat: add user profile feature"
  - packages/shared: User 타입 추가
  - packages/api: User API 구현
  - packages/web: User 프로필 페이지 추가
```

### 4. 쉬운 리팩토링

```typescript
// shared에서 타입 변경
export interface Product {
  id: string;
  name: string;
  price: number;
  discount?: number; // 새 필드 추가
}

// TypeScript가 모든 사용처에서 에러 표시
// IDE에서 전체 프로젝트 검색 및 수정 가능
```

## 빌드 최적화

### 1. 증분 빌드 (Turborepo 스타일)

```json
{
  "scripts": {
    "build": "pnpm -r build",
    "build:affected": "nx affected:build"
  }
}
```

### 2. 캐싱

pnpm은 자동으로:
- 전역 store 사용
- 패키지 간 hard link 생성
- 중복 의존성 제거

## 트러블슈팅

### 문제 1: 타입이 인식되지 않음

```bash
# TypeScript 서버 재시작 (VS Code)
Cmd + Shift + P > TypeScript: Restart TS Server

# tsconfig 캐시 삭제
find . -name "*.tsbuildinfo" -delete
```

### 문제 2: 변경사항이 반영되지 않음

```bash
# pnpm store 정리
pnpm store prune

# 의존성 재설치
pnpm clean
pnpm install
```

### 문제 3: 순환 의존성

```bash
# 의존성 그래프 확인
pnpm list --depth=1

# 순환 의존성 찾기
npx madge --circular packages/*/src
```

## 모범 사례

### 1. 패키지 명명 규칙

```
@shop/web      - 애플리케이션
@shop/api      - 애플리케이션
@shop/shared   - 라이브러리
@shop/ui       - 라이브러리
```

### 2. 의존성 관리

- **Root**: 개발 도구 (TypeScript, ESLint, Prettier)
- **Applications**: 프레임워크 및 앱 의존성
- **Libraries**: 최소한의 의존성

### 3. 코드 구조

```
packages/shared/
├── src/
│   ├── types/        # 타입 정의
│   ├── schemas/      # 검증 스키마
│   ├── constants/    # 상수
│   └── utils/        # 유틸리티
└── index.ts          # 진입점
```

### 4. Git 커밋 메시지

```bash
feat(web): add product detail page
fix(api): resolve user authentication bug
refactor(shared): improve type definitions
chore(ui): update button component styles
```

## 다음 단계

1. **CI/CD 설정**: GitHub Actions로 자동 빌드/테스트
2. **Turborepo 도입**: 더 빠른 빌드를 위한 캐싱
3. **Storybook 추가**: UI 컴포넌트 문서화
4. **Testing 강화**: Jest, Playwright 통합

## 참고 자료

- [pnpm Workspace 공식 문서](https://pnpm.io/workspaces)
- [TypeScript Project References](https://www.typescriptlang.org/docs/handbook/project-references.html)
- [모노레포 베스트 프랙티스](https://monorepo.tools/)
