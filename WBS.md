# 온라인 쇼핑몰 MVP 개발 WBS (Work Breakdown Structure)

## 프로젝트 개요

- **프로젝트명**: 온라인 쇼핑몰 MVP
- **프로젝트 기간**: 3개월 (12주)
- **팀 구성**: 풀스택 개발자 2명
- **기술 스택**: Next.js 14, NestJS, PostgreSQL, Redis, Docker, Kubernetes

## 전체 일정 개요

| 단계 | 기간 | 주차 | 주요 목표 |
|------|------|------|-----------|
| Phase 1: 기반 구축 | 3주 | 1-3주 | 인프라, 인증, 기본 CRUD |
| Phase 2: 핵심 기능 | 4주 | 4-7주 | 상품, 장바구니, 주문 |
| Phase 3: 결제/배송 | 3주 | 8-10주 | 결제 연동, 배송 관리 |
| Phase 4: 완성/배포 | 2주 | 11-12주 | 테스트, 최적화, 배포 |

---

## Phase 1: 기반 구축 (Week 1-3)

### Week 1: 프로젝트 초기 설정

| WBS | 작업명 | 담당 | 공수(일) | 산출물 | 우선순위 |
|-----|--------|------|----------|--------|----------|
| 1.1 | 개발 환경 설정 | Dev A, B | 1 | 개발 환경 문서 | 높음 |
| 1.1.1 | pnpm workspace 모노레포 구성 | Dev A | 0.5 | 모노레포 구조 | 높음 |
| 1.1.2 | ESLint, Prettier, Husky 설정 | Dev B | 0.5 | 코드 품질 설정 | 높음 |
| 1.2 | 인프라 구축 | Dev A, B | 2 | Docker Compose | 높음 |
| 1.2.1 | PostgreSQL 설정 | Dev A | 0.5 | DB 스키마 | 높음 |
| 1.2.2 | Redis 설정 | Dev A | 0.5 | 캐시 설정 | 높음 |
| 1.2.3 | Docker 개발 환경 구성 | Dev B | 1 | docker-compose.yml | 높음 |
| 1.3 | 공통 모듈 개발 | Dev A, B | 2 | @shop/shared, @shop/ui | 높음 |
| 1.3.1 | 공통 타입 정의 | Dev A | 1 | TypeScript 타입 | 높음 |
| 1.3.2 | 공통 UI 컴포넌트 | Dev B | 1 | Button, Input, Card 등 | 중간 |

**Week 1 산출물**:
- ✅ 모노레포 구조
- ✅ Docker 개발 환경
- ✅ 공통 타입 및 UI 컴포넌트

---

### Week 2: 사용자 인증 시스템

| WBS | 작업명 | 담당 | 공수(일) | 산출물 | 우선순위 |
|-----|--------|------|----------|--------|----------|
| 2.1 | Backend: 인증 API | Dev A | 3 | User Service | 높음 |
| 2.1.1 | User Entity 및 Repository | Dev A | 0.5 | TypeORM Entity | 높음 |
| 2.1.2 | 회원가입 API | Dev A | 1 | POST /api/auth/register | 높음 |
| 2.1.3 | 로그인 API (JWT) | Dev A | 1 | POST /api/auth/login | 높음 |
| 2.1.4 | JWT 인증 가드 | Dev A | 0.5 | AuthGuard | 높음 |
| 2.2 | Frontend: 인증 UI | Dev B | 2 | 로그인/회원가입 페이지 | 높음 |
| 2.2.1 | 회원가입 페이지 | Dev B | 1 | /register | 높음 |
| 2.2.2 | 로그인 페이지 | Dev B | 0.5 | /login | 높음 |
| 2.2.3 | 인증 상태 관리 (Zustand) | Dev B | 0.5 | Auth Store | 높음 |

**Week 2 산출물**:
- ✅ 회원가입/로그인 기능
- ✅ JWT 기반 인증
- ✅ 인증 상태 관리

---

### Week 3: 관리자 기능 & 상품 기본 CRUD

| WBS | 작업명 | 담당 | 공수(일) | 산출물 | 우선순위 |
|-----|--------|------|----------|--------|----------|
| 3.1 | Backend: 상품 API (관리자) | Dev A | 2.5 | Product Service | 높음 |
| 3.1.1 | Product Entity 및 Repository | Dev A | 0.5 | TypeORM Entity | 높음 |
| 3.1.2 | 상품 CRUD API | Dev A | 1.5 | /api/products/* | 높음 |
| 3.1.3 | 이미지 업로드 (S3 or Local) | Dev A | 0.5 | File Upload | 중간 |
| 3.2 | Frontend: 관리자 페이지 | Dev B | 2.5 | Admin Panel | 높음 |
| 3.2.1 | 관리자 레이아웃 | Dev B | 0.5 | /admin/layout | 중간 |
| 3.2.2 | 상품 등록 페이지 | Dev B | 1 | /admin/products/new | 높음 |
| 3.2.3 | 상품 목록/수정/삭제 | Dev B | 1 | /admin/products | 높음 |

**Week 3 산출물**:
- ✅ 상품 관리 API
- ✅ 관리자 상품 등록/수정/삭제 UI
- ✅ 이미지 업로드 기능

---

## Phase 2: 핵심 기능 개발 (Week 4-7)

### Week 4: 상품 목록 및 상세 페이지

| WBS | 작업명 | 담당 | 공수(일) | 산출물 | 우선순위 |
|-----|--------|------|----------|--------|----------|
| 4.1 | Backend: 상품 조회 API | Dev A | 2 | Product Query API | 높음 |
| 4.1.1 | 상품 목록 API (페이지네이션) | Dev A | 1 | GET /api/products | 높음 |
| 4.1.2 | 상품 검색/필터링 | Dev A | 0.5 | Query Params | 중간 |
| 4.1.3 | 상품 상세 API | Dev A | 0.5 | GET /api/products/:id | 높음 |
| 4.1.4 | Redis 캐싱 적용 | Dev A | 1 | Cache Layer | 중간 |
| 4.2 | Frontend: 사용자 상품 페이지 | Dev B | 3 | Product Pages | 높음 |
| 4.2.1 | 홈페이지 (상품 목록) | Dev B | 1 | / | 높음 |
| 4.2.2 | 상품 상세 페이지 | Dev B | 1.5 | /products/:id | 높음 |
| 4.2.3 | 검색 및 필터 UI | Dev B | 0.5 | Search/Filter | 중간 |

**Week 4 산출물**:
- ✅ 상품 목록 (페이지네이션, 검색)
- ✅ 상품 상세 페이지
- ✅ Redis 캐싱

---

### Week 5: 장바구니 기능

| WBS | 작업명 | 담당 | 공수(일) | 산출물 | 우선순위 |
|-----|--------|------|----------|--------|----------|
| 5.1 | Backend: 장바구니 API | Dev A | 2.5 | Cart Service | 높음 |
| 5.1.1 | Cart Entity 및 Repository | Dev A | 0.5 | TypeORM Entity | 높음 |
| 5.1.2 | 장바구니 추가 API | Dev A | 0.5 | POST /api/cart | 높음 |
| 5.1.3 | 장바구니 조회/수정/삭제 | Dev A | 1 | Cart CRUD | 높음 |
| 5.1.4 | Redis에 장바구니 캐싱 | Dev A | 0.5 | Cart Cache | 중간 |
| 5.2 | Frontend: 장바구니 UI | Dev B | 2.5 | Cart Pages | 높음 |
| 5.2.1 | 장바구니 페이지 | Dev B | 1.5 | /cart | 높음 |
| 5.2.2 | 장바구니 상태 관리 | Dev B | 0.5 | Cart Store | 높음 |
| 5.2.3 | 수량 변경 및 삭제 기능 | Dev B | 0.5 | Cart Actions | 높음 |

**Week 5 산출물**:
- ✅ 장바구니 추가/조회/수정/삭제
- ✅ 장바구니 페이지
- ✅ 장바구니 상태 관리

---

### Week 6: 주문 생성 및 관리

| WBS | 작업명 | 담당 | 공수(일) | 산출물 | 우선순위 |
|-----|--------|------|----------|--------|----------|
| 6.1 | Backend: 주문 API | Dev A | 3 | Order Service | 높음 |
| 6.1.1 | Order Entity 및 Repository | Dev A | 0.5 | TypeORM Entity | 높음 |
| 6.1.2 | 주문 생성 API | Dev A | 1.5 | POST /api/orders | 높음 |
| 6.1.3 | 주문 목록/상세 조회 API | Dev A | 0.5 | GET /api/orders | 높음 |
| 6.1.4 | 재고 차감 로직 (트랜잭션) | Dev A | 0.5 | Stock Management | 높음 |
| 6.2 | Frontend: 주문 UI | Dev B | 2 | Order Pages | 높음 |
| 6.2.1 | 주문하기 페이지 | Dev B | 1 | /checkout | 높음 |
| 6.2.2 | 주문 완료 페이지 | Dev B | 0.5 | /orders/complete | 중간 |
| 6.2.3 | 주문 내역 페이지 | Dev B | 0.5 | /orders | 높음 |

**Week 6 산출물**:
- ✅ 주문 생성 기능
- ✅ 주문 목록/상세
- ✅ 재고 관리

---

### Week 7: 마이페이지 및 리뷰 기능

| WBS | 작업명 | 담당 | 공수(일) | 산출물 | 우선순위 |
|-----|--------|------|----------|--------|----------|
| 7.1 | Backend: 사용자 프로필 API | Dev A | 1.5 | Profile Service | 중간 |
| 7.1.1 | 프로필 조회/수정 API | Dev A | 1 | /api/users/profile | 중간 |
| 7.1.2 | 비밀번호 변경 API | Dev A | 0.5 | PUT /api/users/password | 중간 |
| 7.2 | Backend: 리뷰 API | Dev A | 1.5 | Review Service | 중간 |
| 7.2.1 | Review Entity 및 Repository | Dev A | 0.5 | TypeORM Entity | 중간 |
| 7.2.2 | 리뷰 CRUD API | Dev A | 1 | /api/reviews | 중간 |
| 7.3 | Frontend: 마이페이지 | Dev B | 2 | My Page | 중간 |
| 7.3.1 | 프로필 페이지 | Dev B | 1 | /mypage | 중간 |
| 7.3.2 | 리뷰 작성/목록 UI | Dev B | 1 | Review UI | 중간 |

**Week 7 산출물**:
- ✅ 마이페이지
- ✅ 리뷰 시스템
- ✅ 프로필 관리

---

## Phase 3: 결제 및 배송 (Week 8-10)

### Week 8: 결제 연동 (Toss Payments)

| WBS | 작업명 | 담당 | 공수(일) | 산출물 | 우선순위 |
|-----|--------|------|----------|--------|----------|
| 8.1 | Backend: 결제 API | Dev A | 3 | Payment Service | 높음 |
| 8.1.1 | Payment Entity 및 Repository | Dev A | 0.5 | TypeORM Entity | 높음 |
| 8.1.2 | Toss Payments SDK 연동 | Dev A | 1 | Payment Gateway | 높음 |
| 8.1.3 | 결제 승인 API | Dev A | 1 | POST /api/payments/confirm | 높음 |
| 8.1.4 | Webhook 처리 | Dev A | 0.5 | Webhook Handler | 높음 |
| 8.2 | Frontend: 결제 UI | Dev B | 2 | Payment Pages | 높음 |
| 8.2.1 | 결제 페이지 (Toss Widget) | Dev B | 1.5 | /payment | 높음 |
| 8.2.2 | 결제 성공/실패 페이지 | Dev B | 0.5 | Payment Result | 높음 |

**Week 8 산출물**:
- ✅ Toss Payments 연동
- ✅ 결제 승인 프로세스
- ✅ Webhook 처리

---

### Week 9: 배송 관리

| WBS | 작업명 | 담당 | 공수(일) | 산출물 | 우선순위 |
|-----|--------|------|----------|--------|----------|
| 9.1 | Backend: 배송 API | Dev A | 2.5 | Shipping Service | 높음 |
| 9.1.1 | Shipping Entity 및 Repository | Dev A | 0.5 | TypeORM Entity | 높음 |
| 9.1.2 | 배송 생성 API | Dev A | 0.5 | POST /api/shipping | 높음 |
| 9.1.3 | 배송 상태 업데이트 API | Dev A | 0.5 | PUT /api/shipping/:id | 높음 |
| 9.1.4 | 배송 조회 API | Dev A | 0.5 | GET /api/shipping | 높음 |
| 9.1.5 | 택배사 API 연동 (Mock) | Dev A | 0.5 | Courier Integration | 낮음 |
| 9.2 | Frontend: 배송 추적 UI | Dev B | 2 | Shipping UI | 중간 |
| 9.2.1 | 배송 추적 페이지 | Dev B | 1 | /orders/:id/shipping | 중간 |
| 9.2.2 | 배송 상태 표시 | Dev B | 1 | Status Badge | 중간 |
| 9.3 | 알림 시스템 | Dev A | 0.5 | Notification | 중간 |
| 9.3.1 | 이메일 알림 (주문/배송) | Dev A | 0.5 | Email Service | 중간 |

**Week 9 산출물**:
- ✅ 배송 관리 시스템
- ✅ 배송 추적
- ✅ 알림 기능

---

### Week 10: 관리자 대시보드

| WBS | 작업명 | 담당 | 공수(일) | 산출물 | 우선순위 |
|-----|--------|------|----------|--------|----------|
| 10.1 | Backend: 통계 API | Dev A | 2 | Analytics Service | 중간 |
| 10.1.1 | 매출 통계 API | Dev A | 0.5 | Sales Analytics | 중간 |
| 10.1.2 | 주문 통계 API | Dev A | 0.5 | Order Analytics | 중간 |
| 10.1.3 | 상품 통계 API | Dev A | 0.5 | Product Analytics | 중간 |
| 10.1.4 | 대시보드 데이터 집계 | Dev A | 0.5 | Dashboard Data | 중간 |
| 10.2 | Frontend: 대시보드 UI | Dev B | 3 | Admin Dashboard | 중간 |
| 10.2.1 | 대시보드 레이아웃 | Dev B | 0.5 | Dashboard Layout | 중간 |
| 10.2.2 | 매출/주문 차트 | Dev B | 1 | Charts (Chart.js) | 중간 |
| 10.2.3 | 주문 관리 페이지 | Dev B | 1 | Order Management | 높음 |
| 10.2.4 | 배송 관리 페이지 | Dev B | 0.5 | Shipping Management | 중간 |

**Week 10 산출물**:
- ✅ 관리자 대시보드
- ✅ 통계 및 차트
- ✅ 주문/배송 관리 UI

---

## Phase 4: 테스트 및 배포 (Week 11-12)

### Week 11: 테스트 및 버그 수정

| WBS | 작업명 | 담당 | 공수(일) | 산출물 | 우선순위 |
|-----|--------|------|----------|--------|----------|
| 11.1 | Backend 테스트 | Dev A | 2.5 | Test Coverage | 높음 |
| 11.1.1 | 단위 테스트 작성 (Jest) | Dev A | 1 | Unit Tests | 높음 |
| 11.1.2 | E2E 테스트 작성 | Dev A | 1 | E2E Tests | 중간 |
| 11.1.3 | API 문서화 (Swagger) | Dev A | 0.5 | API Docs | 중간 |
| 11.2 | Frontend 테스트 | Dev B | 2 | Test Coverage | 높음 |
| 11.2.1 | 컴포넌트 테스트 (Jest) | Dev B | 1 | Component Tests | 중간 |
| 11.2.2 | E2E 테스트 (Playwright) | Dev B | 1 | E2E Tests | 높음 |
| 11.3 | 버그 수정 및 리팩토링 | Dev A, B | 0.5 | Bug Fixes | 높음 |

**Week 11 산출물**:
- ✅ 테스트 코드
- ✅ API 문서
- ✅ 버그 수정

---

### Week 12: 배포 및 최적화

| WBS | 작업명 | 담당 | 공수(일) | 산출물 | 우선순위 |
|-----|--------|------|----------|--------|----------|
| 12.1 | CI/CD 파이프라인 구축 | Dev A | 2 | GitHub Actions | 높음 |
| 12.1.1 | GitHub Actions 워크플로우 | Dev A | 1 | CI/CD Pipeline | 높음 |
| 12.1.2 | Docker 이미지 빌드/푸시 | Dev A | 0.5 | Container Registry | 높음 |
| 12.1.3 | Kubernetes 배포 설정 | Dev A | 0.5 | K8s Manifests | 높음 |
| 12.2 | 성능 최적화 | Dev B | 2 | Performance | 중간 |
| 12.2.1 | Next.js 빌드 최적화 | Dev B | 0.5 | Build Optimization | 중간 |
| 12.2.2 | 이미지 최적화 (CDN) | Dev B | 0.5 | Image CDN | 중간 |
| 12.2.3 | Database 인덱스 최적화 | Dev B | 0.5 | DB Optimization | 중간 |
| 12.2.4 | Lighthouse 점수 개선 | Dev B | 0.5 | Web Vitals | 낮음 |
| 12.3 | 프로덕션 배포 | Dev A, B | 1 | Production | 높음 |
| 12.3.1 | Staging 환경 배포 | Dev A | 0.5 | Staging Deploy | 높음 |
| 12.3.2 | Production 환경 배포 | Dev A, B | 0.5 | Production Deploy | 높음 |

**Week 12 산출물**:
- ✅ CI/CD 파이프라인
- ✅ 프로덕션 배포
- ✅ 성능 최적화

---

## 산출물 체크리스트

### 문서
- [ ] 시스템 아키텍처 문서
- [ ] API 명세서 (Swagger)
- [ ] 데이터베이스 스키마
- [ ] 배포 가이드
- [ ] 사용자 매뉴얼

### 코드
- [ ] Frontend (Next.js) 소스코드
- [ ] Backend (NestJS) 소스코드
- [ ] 공통 라이브러리 (@shop/shared, @shop/ui)
- [ ] 테스트 코드
- [ ] CI/CD 스크립트

### 인프라
- [ ] Docker Compose 설정
- [ ] Kubernetes 매니페스트
- [ ] GitHub Actions 워크플로우
- [ ] 환경 변수 설정

---

## 주요 기능 목록 (MVP Scope)

### 사용자 기능
- [x] 회원가입 / 로그인 / 로그아웃
- [x] 상품 목록 조회 (검색, 필터링, 페이지네이션)
- [x] 상품 상세 조회
- [x] 장바구니 추가/수정/삭제
- [x] 주문 생성
- [x] 결제 (Toss Payments)
- [x] 주문 내역 조회
- [x] 배송 추적
- [x] 리뷰 작성/조회
- [x] 마이페이지 (프로필 수정)

### 관리자 기능
- [x] 상품 등록/수정/삭제
- [x] 주문 관리
- [x] 배송 상태 업데이트
- [x] 대시보드 (매출, 주문 통계)

---

## 리스크 관리

| 리스크 | 발생 가능성 | 영향도 | 대응 방안 |
|--------|-------------|--------|-----------|
| 결제 연동 지연 | 중간 | 높음 | Week 8 시작 전 Toss API 문서 숙지 |
| 인프라 구축 실패 | 낮음 | 높음 | Docker Compose로 먼저 구축 후 K8s 적용 |
| 팀원 리소스 부족 | 중간 | 중간 | 우선순위 낮은 기능 Phase 2로 이동 |
| 성능 이슈 | 중간 | 중간 | Week 4부터 Redis 캐싱 조기 적용 |
| 테스트 시간 부족 | 높음 | 높음 | 개발 중 단위 테스트 병행 작성 |

---

## 마일스톤

```mermaid
gantt
    title 온라인 쇼핑몰 MVP 개발 일정
    dateFormat  YYYY-MM-DD
    section Phase 1
    기반 구축           :2025-01-01, 21d
    section Phase 2
    핵심 기능 개발      :2025-01-22, 28d
    section Phase 3
    결제/배송           :2025-02-19, 21d
    section Phase 4
    테스트/배포         :2025-03-12, 14d
```

| 마일스톤 | 날짜 | 주요 달성 목표 |
|----------|------|----------------|
| M1: Alpha | Week 3 종료 | 인증, 상품 관리 완료 |
| M2: Beta | Week 7 종료 | 주문, 장바구니 완료 |
| M3: RC | Week 10 종료 | 결제, 배송 완료 |
| M4: Release | Week 12 종료 | 프로덕션 배포 |

---

## 일일 스탠드업 미팅 가이드

**매일 오전 10시 (15분)**

1. 어제 한 일
2. 오늘 할 일
3. 블로커 사항

**주간 회고 (금요일 오후 4시, 1시간)**

1. 이번 주 완료 항목
2. 다음 주 계획
3. 개선 사항

---

## 성공 지표 (KPI)

| 지표 | 목표값 | 측정 방법 |
|------|--------|-----------|
| MVP 완성도 | 100% | WBS 항목 완료율 |
| 코드 커버리지 | 70% 이상 | Jest Coverage |
| API 응답 시간 | < 200ms | Postman 테스트 |
| Lighthouse 점수 | 90점 이상 | Chrome DevTools |
| 배포 성공률 | 100% | CI/CD 파이프라인 |

---

## 참고 사항

### 개발 우선순위
1. **높음**: MVP 필수 기능
2. **중간**: 있으면 좋은 기능
3. **낮음**: 추후 개선 가능

### 기술 부채 관리
- 매주 금요일 오후 2시간: 리팩토링 시간
- 코드 리뷰 필수 (PR 머지 전)
- 기술 부채 이슈 라벨링

### 커뮤니케이션
- Slack: 일상 커뮤니케이션
- GitHub Issues: 버그 및 기능 요청
- GitHub Projects: 작업 관리
- Notion: 문서 관리
