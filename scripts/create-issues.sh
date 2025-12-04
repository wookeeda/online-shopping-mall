#!/bin/bash

# GitHub Issues 자동 생성 스크립트
# 사용법: ./scripts/create-issues.sh <owner/repo>
# 예시: ./scripts/create-issues.sh myusername/online-shopping-mall

set -e

# 저장소 확인
if [ -n "$1" ]; then
  # 인자로 저장소가 제공된 경우
  REPO=$1
else
  # Git 원격 저장소에서 추출 시도
  REPO=$(git remote get-url origin 2>/dev/null | sed -E 's/.*[:/]([^/]+\/[^/]+)(\.git)?$/\1/')

  # Git 원격 저장소가 없으면 gh repo view 사용
  if [ -z "$REPO" ]; then
    REPO=$(gh repo view --json nameWithOwner -q .nameWithOwner 2>/dev/null)
  fi
fi

if [ -z "$REPO" ]; then
  echo "❌ 오류: 저장소를 지정해주세요."
  echo ""
  echo "사용법:"
  echo "  $0 <owner/repo>"
  echo ""
  echo "예시:"
  echo "  $0 wookeeda/online-shopping-mall"
  echo ""
  exit 1
fi

echo "📦 저장소: $REPO"
echo "🚀 GitHub Issues 생성을 시작합니다..."
echo ""

# 레이블 생성
echo "🏷️  레이블 생성 중..."

# 레이블 생성 함수
create_label() {
  local name=$1
  local color=$2
  local desc=$3

  if gh label list --repo "$REPO" | grep -q "^$name"; then
    echo "  ✓ 레이블 '$name' 이미 존재"
  else
    gh label create "$name" --color "$color" --description "$desc" --repo "$REPO"
    echo "  ✓ 레이블 '$name' 생성 완료"
  fi
}

create_label "phase-1" "0E8A16" "Phase 1: 기반 구축"
create_label "phase-2" "1D76DB" "Phase 2: 핵심 기능"
create_label "phase-3" "5319E7" "Phase 3: 결제/배송"
create_label "phase-4" "B60205" "Phase 4: 테스트/배포"

create_label "backend" "D93F0B" "Backend 작업"
create_label "frontend" "0075CA" "Frontend 작업"
create_label "infra" "C2E0C6" "인프라 작업"

create_label "priority-high" "D73A4A" "높은 우선순위"
create_label "priority-medium" "FBCA04" "중간 우선순위"
create_label "priority-low" "0E8A16" "낮은 우선순위"

echo ""
echo "✅ 레이블 생성 완료"
echo ""
echo "📝 Issues 생성 중..."
echo ""

# ============================================================================
# Phase 1: 기반 구축 (Week 1-3)
# ============================================================================

# Week 1: 프로젝트 초기 설정
gh issue create --repo "$REPO" \
  --title "[Week 1] pnpm workspace 모노레포 구성" \
  --body "## 작업 내용
- pnpm-workspace.yaml 설정
- 패키지 구조 생성 (web, api, shared, ui)
- tsconfig.base.json 공통 설정

## 산출물
- 모노레포 구조

## 담당
Dev A

## 공수
0.5일" \
  --label "phase-1,infra,priority-high" \
  --milestone "Phase 1: 기반 구축"

gh issue create --repo "$REPO" \
  --title "[Week 1] ESLint, Prettier, Husky 설정" \
  --body "## 작업 내용
- ESLint 설정 파일 구성
- Prettier 설정
- Husky Git hooks 설정
- lint-staged 구성

## 산출물
- 코드 품질 설정

## 담당
Dev B

## 공수
0.5일" \
  --label "phase-1,infra,priority-high" \
  --milestone "Phase 1: 기반 구축"

gh issue create --repo "$REPO" \
  --title "[Week 1] PostgreSQL 설정" \
  --body "## 작업 내용
- PostgreSQL Docker 이미지 설정
- 초기 데이터베이스 스키마 생성
- TypeORM 연결 설정

## 산출물
- DB 스키마

## 담당
Dev A

## 공수
0.5일" \
  --label "phase-1,backend,infra,priority-high" \
  --milestone "Phase 1: 기반 구축"

gh issue create --repo "$REPO" \
  --title "[Week 1] Redis 설정" \
  --body "## 작업 내용
- Redis Docker 이미지 설정
- NestJS Redis 모듈 연결
- 캐시 매니저 설정

## 산출물
- 캐시 설정

## 담당
Dev A

## 공수
0.5일" \
  --label "phase-1,backend,infra,priority-high" \
  --milestone "Phase 1: 기반 구축"

gh issue create --repo "$REPO" \
  --title "[Week 1] Docker 개발 환경 구성" \
  --body "## 작업 내용
- Dockerfile 작성 (web, api)
- docker-compose.yml 작성
- 개발 환경 최적화

## 산출물
- docker-compose.yml

## 담당
Dev B

## 공수
1일" \
  --label "phase-1,infra,priority-high" \
  --milestone "Phase 1: 기반 구축"

gh issue create --repo "$REPO" \
  --title "[Week 1] 공통 타입 정의 (@shop/shared)" \
  --body "## 작업 내용
- User, Product, Order, Payment, Shipping 타입 정의
- Zod 스키마 작성
- 상수 및 유틸리티 함수

## 산출물
- TypeScript 타입 및 스키마

## 담당
Dev A

## 공수
1일" \
  --label "phase-1,backend,priority-high" \
  --milestone "Phase 1: 기반 구축"

gh issue create --repo "$REPO" \
  --title "[Week 1] 공통 UI 컴포넌트 (@shop/ui)" \
  --body "## 작업 내용
- Button, Input, Card, Badge 컴포넌트 개발
- Tailwind CSS 스타일링
- Storybook 설정 (선택)

## 산출물
- 재사용 가능한 UI 컴포넌트

## 담당
Dev B

## 공수
1일" \
  --label "phase-1,frontend,priority-medium" \
  --milestone "Phase 1: 기반 구축"

# Week 2: 사용자 인증 시스템
gh issue create --repo "$REPO" \
  --title "[Week 2] User Entity 및 Repository" \
  --body "## 작업 내용
- User Entity 생성 (TypeORM)
- User Repository 구현
- 마이그레이션 파일 생성

## 산출물
- TypeORM Entity

## 담당
Dev A

## 공수
0.5일" \
  --label "phase-1,backend,priority-high" \
  --milestone "Phase 1: 기반 구축"

gh issue create --repo "$REPO" \
  --title "[Week 2] 회원가입 API" \
  --body "## 작업 내용
- POST /api/auth/register 엔드포인트
- 비밀번호 해싱 (bcrypt)
- 이메일 중복 체크
- 입력 검증 (class-validator)

## 산출물
- POST /api/auth/register

## 담당
Dev A

## 공수
1일" \
  --label "phase-1,backend,priority-high" \
  --milestone "Phase 1: 기반 구축"

gh issue create --repo "$REPO" \
  --title "[Week 2] 로그인 API (JWT)" \
  --body "## 작업 내용
- POST /api/auth/login 엔드포인트
- JWT 토큰 발급
- Refresh Token 구현
- 로그인 검증

## 산출물
- POST /api/auth/login

## 담당
Dev A

## 공수
1일" \
  --label "phase-1,backend,priority-high" \
  --milestone "Phase 1: 기반 구축"

gh issue create --repo "$REPO" \
  --title "[Week 2] JWT 인증 가드" \
  --body "## 작업 내용
- AuthGuard 구현
- JWT Strategy 설정
- 토큰 검증 로직
- 데코레이터 생성 (@CurrentUser)

## 산출물
- AuthGuard

## 담당
Dev A

## 공수
0.5일" \
  --label "phase-1,backend,priority-high" \
  --milestone "Phase 1: 기반 구축"

gh issue create --repo "$REPO" \
  --title "[Week 2] 회원가입 페이지" \
  --body "## 작업 내용
- /register 페이지 개발
- 회원가입 폼 구현
- 입력 검증 (zod)
- API 연동

## 산출물
- /register

## 담당
Dev B

## 공수
1일" \
  --label "phase-1,frontend,priority-high" \
  --milestone "Phase 1: 기반 구축"

gh issue create --repo "$REPO" \
  --title "[Week 2] 로그인 페이지" \
  --body "## 작업 내용
- /login 페이지 개발
- 로그인 폼 구현
- 에러 핸들링
- API 연동

## 산출물
- /login

## 담당
Dev B

## 공수
0.5일" \
  --label "phase-1,frontend,priority-high" \
  --milestone "Phase 1: 기반 구축"

gh issue create --repo "$REPO" \
  --title "[Week 2] 인증 상태 관리 (Zustand)" \
  --body "## 작업 내용
- Zustand store 생성
- 로그인/로그아웃 액션
- 토큰 관리 (localStorage)
- Protected Route 구현

## 산출물
- Auth Store

## 담당
Dev B

## 공수
0.5일" \
  --label "phase-1,frontend,priority-high" \
  --milestone "Phase 1: 기반 구축"

# Week 3: 관리자 기능 & 상품 기본 CRUD
gh issue create --repo "$REPO" \
  --title "[Week 3] Product Entity 및 Repository" \
  --body "## 작업 내용
- Product Entity 생성 (TypeORM)
- Product Repository 구현
- 마이그레이션 파일 생성

## 산출물
- TypeORM Entity

## 담당
Dev A

## 공수
0.5일" \
  --label "phase-1,backend,priority-high" \
  --milestone "Phase 1: 기반 구축"

gh issue create --repo "$REPO" \
  --title "[Week 3] 상품 CRUD API" \
  --body "## 작업 내용
- POST /api/products (상품 등록)
- GET /api/products/:id (상품 조회)
- PUT /api/products/:id (상품 수정)
- DELETE /api/products/:id (상품 삭제)
- 관리자 권한 체크

## 산출물
- /api/products/*

## 담당
Dev A

## 공수
1.5일" \
  --label "phase-1,backend,priority-high" \
  --milestone "Phase 1: 기반 구축"

gh issue create --repo "$REPO" \
  --title "[Week 3] 이미지 업로드 기능" \
  --body "## 작업 내용
- 파일 업로드 엔드포인트
- S3 또는 로컬 스토리지 연동
- 이미지 리사이징 (sharp)
- 파일 검증

## 산출물
- File Upload API

## 담당
Dev A

## 공수
0.5일" \
  --label "phase-1,backend,priority-medium" \
  --milestone "Phase 1: 기반 구축"

gh issue create --repo "$REPO" \
  --title "[Week 3] 관리자 레이아웃" \
  --body "## 작업 내용
- /admin 레이아웃 구성
- 사이드바 네비게이션
- 헤더 및 푸터
- 권한 체크

## 산출물
- /admin/layout

## 담당
Dev B

## 공수
0.5일" \
  --label "phase-1,frontend,priority-medium" \
  --milestone "Phase 1: 기반 구축"

gh issue create --repo "$REPO" \
  --title "[Week 3] 상품 등록 페이지" \
  --body "## 작업 내용
- /admin/products/new 페이지
- 상품 등록 폼
- 이미지 업로드 UI
- API 연동

## 산출물
- /admin/products/new

## 담당
Dev B

## 공수
1일" \
  --label "phase-1,frontend,priority-high" \
  --milestone "Phase 1: 기반 구축"

gh issue create --repo "$REPO" \
  --title "[Week 3] 상품 목록/수정/삭제 (관리자)" \
  --body "## 작업 내용
- /admin/products 목록 페이지
- 상품 수정 페이지
- 상품 삭제 기능
- 검색 및 필터

## 산출물
- /admin/products

## 담당
Dev B

## 공수
1일" \
  --label "phase-1,frontend,priority-high" \
  --milestone "Phase 1: 기반 구축"

# ============================================================================
# Phase 2: 핵심 기능 개발 (Week 4-7)
# ============================================================================

# Week 4: 상품 목록 및 상세 페이지
gh issue create --repo "$REPO" \
  --title "[Week 4] 상품 목록 API (페이지네이션)" \
  --body "## 작업 내용
- GET /api/products (페이지네이션)
- QueryBuilder 구현
- 정렬 기능
- DTO 정의

## 산출물
- GET /api/products

## 담당
Dev A

## 공수
1일" \
  --label "phase-2,backend,priority-high" \
  --milestone "Phase 2: 핵심 기능"

gh issue create --repo "$REPO" \
  --title "[Week 4] 상품 검색/필터링" \
  --body "## 작업 내용
- 키워드 검색
- 카테고리 필터
- 가격 범위 필터
- Full-text search (선택)

## 산출물
- Query Params

## 담당
Dev A

## 공수
0.5일" \
  --label "phase-2,backend,priority-medium" \
  --milestone "Phase 2: 핵심 기능"

gh issue create --repo "$REPO" \
  --title "[Week 4] 상품 상세 API" \
  --body "## 작업 내용
- GET /api/products/:id
- 관련 상품 추천 (선택)
- 조회수 증가

## 산출물
- GET /api/products/:id

## 담당
Dev A

## 공수
0.5일" \
  --label "phase-2,backend,priority-high" \
  --milestone "Phase 2: 핵심 기능"

gh issue create --repo "$REPO" \
  --title "[Week 4] Redis 캐싱 적용" \
  --body "## 작업 내용
- 상품 목록 캐싱
- 상품 상세 캐싱
- Cache-Aside 패턴 구현
- TTL 설정

## 산출물
- Cache Layer

## 담당
Dev A

## 공수
1일" \
  --label "phase-2,backend,priority-medium" \
  --milestone "Phase 2: 핵심 기능"

gh issue create --repo "$REPO" \
  --title "[Week 4] 홈페이지 (상품 목록)" \
  --body "## 작업 내용
- / 페이지 개발
- 상품 그리드 레이아웃
- 페이지네이션 UI
- 로딩 상태 처리

## 산출물
- /

## 담당
Dev B

## 공수
1일" \
  --label "phase-2,frontend,priority-high" \
  --milestone "Phase 2: 핵심 기능"

gh issue create --repo "$REPO" \
  --title "[Week 4] 상품 상세 페이지" \
  --body "## 작업 내용
- /products/:id 페이지
- 이미지 갤러리
- 상품 정보 표시
- 장바구니 담기 버튼

## 산출물
- /products/:id

## 담당
Dev B

## 공수
1.5일" \
  --label "phase-2,frontend,priority-high" \
  --milestone "Phase 2: 핵심 기능"

gh issue create --repo "$REPO" \
  --title "[Week 4] 검색 및 필터 UI" \
  --body "## 작업 내용
- 검색바 구현
- 필터 사이드바
- 정렬 드롭다운
- URL 쿼리 스트링 연동

## 산출물
- Search/Filter UI

## 담당
Dev B

## 공수
0.5일" \
  --label "phase-2,frontend,priority-medium" \
  --milestone "Phase 2: 핵심 기능"

# Week 5: 장바구니 기능
gh issue create --repo "$REPO" \
  --title "[Week 5] Cart Entity 및 Repository" \
  --body "## 작업 내용
- Cart Entity 생성
- CartItem Entity 생성
- Repository 구현

## 산출물
- TypeORM Entity

## 담당
Dev A

## 공수
0.5일" \
  --label "phase-2,backend,priority-high" \
  --milestone "Phase 2: 핵심 기능"

gh issue create --repo "$REPO" \
  --title "[Week 5] 장바구니 API" \
  --body "## 작업 내용
- POST /api/cart (추가)
- GET /api/cart (조회)
- PUT /api/cart/:id (수량 변경)
- DELETE /api/cart/:id (삭제)

## 산출물
- Cart CRUD API

## 담당
Dev A

## 공수
1.5일" \
  --label "phase-2,backend,priority-high" \
  --milestone "Phase 2: 핵심 기능"

gh issue create --repo "$REPO" \
  --title "[Week 5] Redis 장바구니 캐싱" \
  --body "## 작업 내용
- Redis에 장바구니 데이터 저장
- 세션 기반 장바구니 (비로그인)
- DB와 동기화

## 산출물
- Cart Cache

## 담당
Dev A

## 공수
0.5일" \
  --label "phase-2,backend,priority-medium" \
  --milestone "Phase 2: 핵심 기능"

gh issue create --repo "$REPO" \
  --title "[Week 5] 장바구니 페이지" \
  --body "## 작업 내용
- /cart 페이지 개발
- 장바구니 아이템 리스트
- 총 금액 계산
- 주문하기 버튼

## 산출물
- /cart

## 담당
Dev B

## 공수
1.5일" \
  --label "phase-2,frontend,priority-high" \
  --milestone "Phase 2: 핵심 기능"

gh issue create --repo "$REPO" \
  --title "[Week 5] 장바구니 상태 관리" \
  --body "## 작업 내용
- Zustand store 생성
- 장바구니 액션 (추가, 수정, 삭제)
- 낙관적 업데이트
- API 연동

## 산출물
- Cart Store

## 담당
Dev B

## 공수
0.5일" \
  --label "phase-2,frontend,priority-high" \
  --milestone "Phase 2: 핵심 기능"

gh issue create --repo "$REPO" \
  --title "[Week 5] 수량 변경 및 삭제 기능" \
  --body "## 작업 내용
- 수량 증가/감소 버튼
- 삭제 버튼
- 선택 삭제 기능
- 재고 확인

## 산출물
- Cart Actions

## 담당
Dev B

## 공수
0.5일" \
  --label "phase-2,frontend,priority-high" \
  --milestone "Phase 2: 핵심 기능"

# Week 6: 주문 생성 및 관리
gh issue create --repo "$REPO" \
  --title "[Week 6] Order Entity 및 Repository" \
  --body "## 작업 내용
- Order Entity 생성
- OrderItem Entity 생성
- Repository 구현

## 산출물
- TypeORM Entity

## 담당
Dev A

## 공수
0.5일" \
  --label "phase-2,backend,priority-high" \
  --milestone "Phase 2: 핵심 기능"

gh issue create --repo "$REPO" \
  --title "[Week 6] 주문 생성 API" \
  --body "## 작업 내용
- POST /api/orders
- 장바구니에서 주문 생성
- 주문 검증 (재고, 가격)
- 트랜잭션 처리

## 산출물
- POST /api/orders

## 담당
Dev A

## 공수
1.5일" \
  --label "phase-2,backend,priority-high" \
  --milestone "Phase 2: 핵심 기능"

gh issue create --repo "$REPO" \
  --title "[Week 6] 주문 목록/상세 조회 API" \
  --body "## 작업 내용
- GET /api/orders (사용자별)
- GET /api/orders/:id (상세)
- 주문 상태별 필터

## 산출물
- GET /api/orders

## 담당
Dev A

## 공수
0.5일" \
  --label "phase-2,backend,priority-high" \
  --milestone "Phase 2: 핵심 기능"

gh issue create --repo "$REPO" \
  --title "[Week 6] 재고 차감 로직 (트랜잭션)" \
  --body "## 작업 내용
- 주문 시 재고 차감
- 동시성 제어 (낙관적 락)
- 트랜잭션 롤백 처리
- 재고 부족 에러 처리

## 산출물
- Stock Management

## 담당
Dev A

## 공수
0.5일" \
  --label "phase-2,backend,priority-high" \
  --milestone "Phase 2: 핵심 기능"

gh issue create --repo "$REPO" \
  --title "[Week 6] 주문하기 페이지" \
  --body "## 작업 내용
- /checkout 페이지 개발
- 배송지 입력 폼
- 주문 상품 목록 표시
- 총 금액 계산

## 산출물
- /checkout

## 담당
Dev B

## 공수
1일" \
  --label "phase-2,frontend,priority-high" \
  --milestone "Phase 2: 핵심 기능"

gh issue create --repo "$REPO" \
  --title "[Week 6] 주문 완료 페이지" \
  --body "## 작업 내용
- /orders/complete 페이지
- 주문 정보 표시
- 결제 페이지로 이동

## 산출물
- /orders/complete

## 담당
Dev B

## 공수
0.5일" \
  --label "phase-2,frontend,priority-medium" \
  --milestone "Phase 2: 핵심 기능"

gh issue create --repo "$REPO" \
  --title "[Week 6] 주문 내역 페이지" \
  --body "## 작업 내용
- /orders 페이지 개발
- 주문 목록 표시
- 주문 상태별 필터
- 상세 페이지 링크

## 산출물
- /orders

## 담당
Dev B

## 공수
0.5일" \
  --label "phase-2,frontend,priority-high" \
  --milestone "Phase 2: 핵심 기능"

# Week 7: 마이페이지 및 리뷰 기능
gh issue create --repo "$REPO" \
  --title "[Week 7] 프로필 조회/수정 API" \
  --body "## 작업 내용
- GET /api/users/profile
- PUT /api/users/profile
- 이메일 중복 체크

## 산출물
- /api/users/profile

## 담당
Dev A

## 공수
1일" \
  --label "phase-2,backend,priority-medium" \
  --milestone "Phase 2: 핵심 기능"

gh issue create --repo "$REPO" \
  --title "[Week 7] 비밀번호 변경 API" \
  --body "## 작업 내용
- PUT /api/users/password
- 현재 비밀번호 확인
- 비밀번호 검증

## 산출물
- PUT /api/users/password

## 담당
Dev A

## 공수
0.5일" \
  --label "phase-2,backend,priority-medium" \
  --milestone "Phase 2: 핵심 기능"

gh issue create --repo "$REPO" \
  --title "[Week 7] Review Entity 및 Repository" \
  --body "## 작업 내용
- Review Entity 생성
- Repository 구현
- Product와 관계 설정

## 산출물
- TypeORM Entity

## 담당
Dev A

## 공수
0.5일" \
  --label "phase-2,backend,priority-medium" \
  --milestone "Phase 2: 핵심 기능"

gh issue create --repo "$REPO" \
  --title "[Week 7] 리뷰 CRUD API" \
  --body "## 작업 내용
- POST /api/reviews (작성)
- GET /api/reviews (조회)
- PUT /api/reviews/:id (수정)
- DELETE /api/reviews/:id (삭제)

## 산출물
- /api/reviews

## 담당
Dev A

## 공수
1일" \
  --label "phase-2,backend,priority-medium" \
  --milestone "Phase 2: 핵심 기능"

gh issue create --repo "$REPO" \
  --title "[Week 7] 프로필 페이지" \
  --body "## 작업 내용
- /mypage 페이지 개발
- 프로필 정보 표시
- 프로필 수정 폼
- 비밀번호 변경 폼

## 산출물
- /mypage

## 담당
Dev B

## 공수
1일" \
  --label "phase-2,frontend,priority-medium" \
  --milestone "Phase 2: 핵심 기능"

gh issue create --repo "$REPO" \
  --title "[Week 7] 리뷰 작성/목록 UI" \
  --body "## 작업 내용
- 리뷰 작성 모달
- 별점 입력
- 리뷰 목록 표시
- 수정/삭제 기능

## 산출물
- Review UI

## 담당
Dev B

## 공수
1일" \
  --label "phase-2,frontend,priority-medium" \
  --milestone "Phase 2: 핵심 기능"

# ============================================================================
# Phase 3: 결제 및 배송 (Week 8-10)
# ============================================================================

# Week 8: 결제 연동
gh issue create --repo "$REPO" \
  --title "[Week 8] Payment Entity 및 Repository" \
  --body "## 작업 내용
- Payment Entity 생성
- Repository 구현
- Order와 관계 설정

## 산출물
- TypeORM Entity

## 담당
Dev A

## 공수
0.5일" \
  --label "phase-3,backend,priority-high" \
  --milestone "Phase 3: 결제/배송"

gh issue create --repo "$REPO" \
  --title "[Week 8] Toss Payments SDK 연동" \
  --body "## 작업 내용
- Toss Payments SDK 설치
- 결제 요청 API 구현
- 결제 검증 로직
- 환경 변수 설정

## 산출물
- Payment Gateway

## 담당
Dev A

## 공수
1일" \
  --label "phase-3,backend,priority-high" \
  --milestone "Phase 3: 결제/배송"

gh issue create --repo "$REPO" \
  --title "[Week 8] 결제 승인 API" \
  --body "## 작업 내용
- POST /api/payments/confirm
- 결제 승인 처리
- 주문 상태 업데이트
- 에러 처리

## 산출물
- POST /api/payments/confirm

## 담당
Dev A

## 공수
1일" \
  --label "phase-3,backend,priority-high" \
  --milestone "Phase 3: 결제/배송"

gh issue create --repo "$REPO" \
  --title "[Week 8] Webhook 처리" \
  --body "## 작업 내용
- POST /api/payments/webhook
- 결제 상태 알림 처리
- 서명 검증
- 멱등성 보장

## 산출물
- Webhook Handler

## 담당
Dev A

## 공수
0.5일" \
  --label "phase-3,backend,priority-high" \
  --milestone "Phase 3: 결제/배송"

gh issue create --repo "$REPO" \
  --title "[Week 8] 결제 페이지 (Toss Widget)" \
  --body "## 작업 내용
- /payment 페이지 개발
- Toss Payments Widget 연동
- 결제 수단 선택
- 결제 요청

## 산출물
- /payment

## 담당
Dev B

## 공수
1.5일" \
  --label "phase-3,frontend,priority-high" \
  --milestone "Phase 3: 결제/배송"

gh issue create --repo "$REPO" \
  --title "[Week 8] 결제 성공/실패 페이지" \
  --body "## 작업 내용
- /payment/success 페이지
- /payment/fail 페이지
- 결제 결과 표시
- 주문 내역으로 이동

## 산출물
- Payment Result

## 담당
Dev B

## 공수
0.5일" \
  --label "phase-3,frontend,priority-high" \
  --milestone "Phase 3: 결제/배송"

# Week 9: 배송 관리
gh issue create --repo "$REPO" \
  --title "[Week 9] Shipping Entity 및 Repository" \
  --body "## 작업 내용
- Shipping Entity 생성
- Repository 구현
- Order와 관계 설정

## 산출물
- TypeORM Entity

## 담당
Dev A

## 공수
0.5일" \
  --label "phase-3,backend,priority-high" \
  --milestone "Phase 3: 결제/배송"

gh issue create --repo "$REPO" \
  --title "[Week 9] 배송 CRUD API" \
  --body "## 작업 내용
- POST /api/shipping (생성)
- GET /api/shipping/:orderId (조회)
- PUT /api/shipping/:id (상태 업데이트)
- 배송 상태 enum 정의

## 산출물
- Shipping API

## 담당
Dev A

## 공수
1.5일" \
  --label "phase-3,backend,priority-high" \
  --milestone "Phase 3: 결제/배송"

gh issue create --repo "$REPO" \
  --title "[Week 9] 택배사 API 연동 (Mock)" \
  --body "## 작업 내용
- Mock 택배사 API
- 운송장 번호 생성
- 배송 상태 조회

## 산출물
- Courier Integration

## 담당
Dev A

## 공수
0.5일" \
  --label "phase-3,backend,priority-low" \
  --milestone "Phase 3: 결제/배송"

gh issue create --repo "$REPO" \
  --title "[Week 9] 이메일 알림 서비스" \
  --body "## 작업 내용
- Nodemailer 설정
- 주문 확인 이메일
- 배송 시작 이메일
- 이메일 템플릿

## 산출물
- Email Service

## 담당
Dev A

## 공수
0.5일" \
  --label "phase-3,backend,priority-medium" \
  --milestone "Phase 3: 결제/배송"

gh issue create --repo "$REPO" \
  --title "[Week 9] 배송 추적 페이지" \
  --body "## 작업 내용
- /orders/:id/shipping 페이지
- 배송 정보 표시
- 배송 상태 타임라인
- 운송장 번호

## 산출물
- /orders/:id/shipping

## 담당
Dev B

## 공수
1일" \
  --label "phase-3,frontend,priority-medium" \
  --milestone "Phase 3: 결제/배송"

gh issue create --repo "$REPO" \
  --title "[Week 9] 배송 상태 표시" \
  --body "## 작업 내용
- Status Badge 컴포넌트
- 배송 상태별 색상
- 아이콘 추가
- 진행 상태 표시

## 산출물
- Status Badge

## 담당
Dev B

## 공수
1일" \
  --label "phase-3,frontend,priority-medium" \
  --milestone "Phase 3: 결제/배송"

# Week 10: 관리자 대시보드
gh issue create --repo "$REPO" \
  --title "[Week 10] 통계 API" \
  --body "## 작업 내용
- GET /api/analytics/sales (매출)
- GET /api/analytics/orders (주문)
- GET /api/analytics/products (상품)
- 기간별 집계

## 산출물
- Analytics API

## 담당
Dev A

## 공수
2일" \
  --label "phase-3,backend,priority-medium" \
  --milestone "Phase 3: 결제/배송"

gh issue create --repo "$REPO" \
  --title "[Week 10] 관리자 대시보드 UI" \
  --body "## 작업 내용
- /admin/dashboard 페이지
- 매출/주문 차트 (Chart.js)
- 주요 지표 카드
- 최근 주문 목록

## 산출물
- Admin Dashboard

## 담당
Dev B

## 공수
2일" \
  --label "phase-3,frontend,priority-medium" \
  --milestone "Phase 3: 결제/배송"

gh issue create --repo "$REPO" \
  --title "[Week 10] 주문 관리 페이지 (관리자)" \
  --body "## 작업 내용
- /admin/orders 페이지
- 주문 목록 표시
- 주문 상태 변경
- 검색 및 필터

## 산출물
- Order Management

## 담당
Dev B

## 공수
1일" \
  --label "phase-3,frontend,priority-high" \
  --milestone "Phase 3: 결제/배송"

gh issue create --repo "$REPO" \
  --title "[Week 10] 배송 관리 페이지 (관리자)" \
  --body "## 작업 내용
- /admin/shipping 페이지
- 배송 목록 표시
- 배송 상태 업데이트
- 운송장 번호 입력

## 산출물
- Shipping Management

## 담당
Dev B

## 공수
0.5일" \
  --label "phase-3,frontend,priority-medium" \
  --milestone "Phase 3: 결제/배송"

# ============================================================================
# Phase 4: 테스트 및 배포 (Week 11-12)
# ============================================================================

# Week 11: 테스트
gh issue create --repo "$REPO" \
  --title "[Week 11] Backend 단위 테스트" \
  --body "## 작업 내용
- Jest 테스트 작성
- Service 레이어 테스트
- Repository 테스트
- 목표: 70% 커버리지

## 산출물
- Unit Tests

## 담당
Dev A

## 공수
1일" \
  --label "phase-4,backend,priority-high" \
  --milestone "Phase 4: 테스트/배포"

gh issue create --repo "$REPO" \
  --title "[Week 11] Backend E2E 테스트" \
  --body "## 작업 내용
- E2E 테스트 작성
- API 엔드포인트 테스트
- 주요 플로우 테스트
- Test DB 설정

## 산출물
- E2E Tests

## 담당
Dev A

## 공수
1일" \
  --label "phase-4,backend,priority-medium" \
  --milestone "Phase 4: 테스트/배포"

gh issue create --repo "$REPO" \
  --title "[Week 11] API 문서화 (Swagger)" \
  --body "## 작업 내용
- Swagger 설정
- API 데코레이터 추가
- DTO 문서화
- 예제 응답 작성

## 산출물
- API Docs

## 담당
Dev A

## 공수
0.5일" \
  --label "phase-4,backend,priority-medium" \
  --milestone "Phase 4: 테스트/배포"

gh issue create --repo "$REPO" \
  --title "[Week 11] Frontend 컴포넌트 테스트" \
  --body "## 작업 내용
- Jest + Testing Library
- UI 컴포넌트 테스트
- 폼 검증 테스트
- Mock API 설정

## 산출물
- Component Tests

## 담당
Dev B

## 공수
1일" \
  --label "phase-4,frontend,priority-medium" \
  --milestone "Phase 4: 테스트/배포"

gh issue create --repo "$REPO" \
  --title "[Week 11] Frontend E2E 테스트 (Playwright)" \
  --body "## 작업 내용
- Playwright 설정
- 주요 사용자 플로우 테스트
- 회원가입/로그인 테스트
- 주문 플로우 테스트

## 산출물
- E2E Tests

## 담당
Dev B

## 공수
1일" \
  --label "phase-4,frontend,priority-high" \
  --milestone "Phase 4: 테스트/배포"

gh issue create --repo "$REPO" \
  --title "[Week 11] 버그 수정 및 리팩토링" \
  --body "## 작업 내용
- 테스트 중 발견된 버그 수정
- 코드 리팩토링
- 성능 이슈 해결
- 보안 취약점 점검

## 산출물
- Bug Fixes

## 담당
Dev A, B

## 공수
0.5일" \
  --label "phase-4,priority-high" \
  --milestone "Phase 4: 테스트/배포"

# Week 12: 배포
gh issue create --repo "$REPO" \
  --title "[Week 12] GitHub Actions CI/CD 파이프라인" \
  --body "## 작업 내용
- GitHub Actions 워크플로우 작성
- 테스트 자동화
- 린트 자동화
- 배포 자동화

## 산출물
- CI/CD Pipeline

## 담당
Dev A

## 공수
1일" \
  --label "phase-4,infra,priority-high" \
  --milestone "Phase 4: 테스트/배포"

gh issue create --repo "$REPO" \
  --title "[Week 12] Docker 이미지 빌드/푸시" \
  --body "## 작업 내용
- Multi-stage Dockerfile 최적화
- Docker Hub / GHCR 푸시
- 이미지 태깅 전략
- 이미지 크기 최적화

## 산출물
- Container Registry

## 담당
Dev A

## 공수
0.5일" \
  --label "phase-4,infra,priority-high" \
  --milestone "Phase 4: 테스트/배포"

gh issue create --repo "$REPO" \
  --title "[Week 12] Kubernetes 배포 설정" \
  --body "## 작업 내용
- Deployment YAML 작성
- Service, Ingress 설정
- ConfigMap, Secret 설정
- HPA 설정

## 산출물
- K8s Manifests

## 담당
Dev A

## 공수
0.5일" \
  --label "phase-4,infra,priority-high" \
  --milestone "Phase 4: 테스트/배포"

gh issue create --repo "$REPO" \
  --title "[Week 12] Next.js 빌드 최적화" \
  --body "## 작업 내용
- 번들 사이즈 분석
- Code splitting 최적화
- Tree shaking
- 불필요한 의존성 제거

## 산출물
- Build Optimization

## 담당
Dev B

## 공수
0.5일" \
  --label "phase-4,frontend,priority-medium" \
  --milestone "Phase 4: 테스트/배포"

gh issue create --repo "$REPO" \
  --title "[Week 12] 이미지 최적화 (CDN)" \
  --body "## 작업 내용
- CDN 설정
- next/image 최적화
- WebP 변환
- Lazy loading

## 산출물
- Image CDN

## 담당
Dev B

## 공수
0.5일" \
  --label "phase-4,frontend,priority-medium" \
  --milestone "Phase 4: 테스트/배포"

gh issue create --repo "$REPO" \
  --title "[Week 12] Database 인덱스 최적화" \
  --body "## 작업 내용
- 쿼리 분석
- 인덱스 추가
- 느린 쿼리 최적화
- EXPLAIN ANALYZE

## 산출물
- DB Optimization

## 담당
Dev B

## 공수
0.5일" \
  --label "phase-4,backend,priority-medium" \
  --milestone "Phase 4: 테스트/배포"

gh issue create --repo "$REPO" \
  --title "[Week 12] Lighthouse 점수 개선" \
  --body "## 작업 내용
- Performance 최적화
- SEO 개선
- Accessibility 개선
- Best Practices 적용

## 산출물
- Web Vitals

## 담당
Dev B

## 공수
0.5일" \
  --label "phase-4,frontend,priority-low" \
  --milestone "Phase 4: 테스트/배포"

gh issue create --repo "$REPO" \
  --title "[Week 12] Staging 환경 배포" \
  --body "## 작업 내용
- Staging 환경 구성
- 배포 테스트
- QA 테스트
- 이슈 확인

## 산출물
- Staging Deploy

## 담당
Dev A

## 공수
0.5일" \
  --label "phase-4,infra,priority-high" \
  --milestone "Phase 4: 테스트/배포"

gh issue create --repo "$REPO" \
  --title "[Week 12] Production 환경 배포" \
  --body "## 작업 내용
- Production 배포
- 모니터링 설정
- 로그 확인
- 롤백 계획 수립

## 산출물
- Production Deploy

## 담당
Dev A, B

## 공수
0.5일" \
  --label "phase-4,infra,priority-high" \
  --milestone "Phase 4: 테스트/배포"

echo ""
echo "✅ 모든 Issues 생성 완료!"
echo ""
echo "📊 생성 통계:"
echo "  - Phase 1: ~17개 이슈"
echo "  - Phase 2: ~26개 이슈"
echo "  - Phase 3: ~17개 이슈"
echo "  - Phase 4: ~14개 이슈"
echo "  - 총 ~74개 이슈"
echo ""
echo "🔗 Issues 확인: https://github.com/$REPO/issues"
echo ""
echo "💡 다음 단계:"
echo "  1. GitHub Projects 생성"
echo "  2. Issues를 프로젝트에 추가"
echo "  3. 주차별 Sprint 설정"
echo "  4. 팀원에게 이슈 할당"
