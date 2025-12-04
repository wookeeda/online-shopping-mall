# 온라인 쇼핑몰 마이크로서비스 아키텍처

## 아키텍처 개요

이 문서는 온라인 쇼핑몰 서비스를 위한 마이크로서비스 아키텍처를 설명합니다.

### 주요 서비스

1. **API Gateway**: 모든 클라이언트 요청의 진입점
2. **User Service**: 사용자 인증 및 관리
3. **Product Service**: 상품 관리 및 조회
4. **Order Service**: 주문 처리 및 관리
5. **Payment Service**: 결제 처리
6. **Shipping Service**: 배송 추적 및 관리
7. **Notification Service**: 알림 발송 (이메일, SMS)

## 전체 시스템 아키텍처

```mermaid
graph TB
    subgraph "Client Layer"
        WEB[Web Application]
        MOBILE[Mobile App]
        ADMIN[Admin Portal]
    end

    subgraph "API Gateway Layer"
        GATEWAY[API Gateway<br/>- Authentication<br/>- Rate Limiting<br/>- Load Balancing]
    end

    subgraph "Microservices Layer"
        USER[User Service<br/>- Registration<br/>- Login/Logout<br/>- Profile Management]
        PRODUCT[Product Service<br/>- Product CRUD<br/>- Inventory Management<br/>- Search/Filter]
        ORDER[Order Service<br/>- Order Creation<br/>- Order Status<br/>- Order History]
        PAYMENT[Payment Service<br/>- Payment Processing<br/>- Refunds<br/>- Payment History]
        SHIPPING[Shipping Service<br/>- Delivery Tracking<br/>- Shipping Methods<br/>- Status Updates]
        NOTIFICATION[Notification Service<br/>- Email Notifications<br/>- SMS Alerts<br/>- Push Notifications]
    end

    subgraph "Data Layer"
        USERDB[(User DB<br/>PostgreSQL)]
        PRODUCTDB[(Product DB<br/>PostgreSQL)]
        ORDERDB[(Order DB<br/>PostgreSQL)]
        PAYMENTDB[(Payment DB<br/>PostgreSQL)]
        SHIPPINGDB[(Shipping DB<br/>PostgreSQL)]
        CACHE[(Redis Cache)]
    end

    subgraph "Message Queue"
        MQ[Message Broker<br/>RabbitMQ/Kafka]
    end

    subgraph "External Services"
        PG[Payment Gateway<br/>Stripe/PayPal]
        COURIER[Courier API<br/>Delivery Partners]
        EMAIL[Email Service<br/>SendGrid]
        SMS[SMS Service<br/>Twilio]
    end

    WEB --> GATEWAY
    MOBILE --> GATEWAY
    ADMIN --> GATEWAY

    GATEWAY --> USER
    GATEWAY --> PRODUCT
    GATEWAY --> ORDER
    GATEWAY --> PAYMENT
    GATEWAY --> SHIPPING

    USER --> USERDB
    PRODUCT --> PRODUCTDB
    PRODUCT --> CACHE
    ORDER --> ORDERDB
    PAYMENT --> PAYMENTDB
    SHIPPING --> SHIPPINGDB

    ORDER --> MQ
    PAYMENT --> MQ
    SHIPPING --> MQ
    USER --> MQ

    MQ --> NOTIFICATION
    MQ --> SHIPPING
    MQ --> ORDER

    PAYMENT --> PG
    SHIPPING --> COURIER
    NOTIFICATION --> EMAIL
    NOTIFICATION --> SMS

    style GATEWAY fill:#4A90E2
    style USER fill:#7ED321
    style PRODUCT fill:#7ED321
    style ORDER fill:#7ED321
    style PAYMENT fill:#7ED321
    style SHIPPING fill:#7ED321
    style NOTIFICATION fill:#7ED321
    style MQ fill:#F5A623
```

## 주문 처리 흐름 (Sequence Diagram)

```mermaid
sequenceDiagram
    participant C as Client
    participant G as API Gateway
    participant U as User Service
    participant P as Product Service
    participant O as Order Service
    participant PAY as Payment Service
    participant S as Shipping Service
    participant MQ as Message Queue
    participant N as Notification Service

    C->>G: 1. Create Order Request
    G->>U: 2. Validate User Token
    U-->>G: 3. Token Valid

    G->>P: 4. Check Product Availability
    P-->>G: 5. Product Available

    G->>O: 6. Create Order
    O->>O: 7. Reserve Items
    O-->>G: 8. Order Created (Pending)
    G-->>C: 9. Order ID

    C->>G: 10. Submit Payment
    G->>PAY: 11. Process Payment
    PAY->>PAY: 12. Validate & Charge
    PAY->>MQ: 13. Publish Payment Success
    PAY-->>G: 14. Payment Confirmed
    G-->>C: 15. Payment Success

    MQ->>O: 16. Payment Success Event
    O->>O: 17. Update Order Status (Paid)
    O->>MQ: 18. Publish Order Confirmed

    MQ->>S: 19. Order Confirmed Event
    S->>S: 20. Create Shipping Record
    S->>MQ: 21. Publish Shipping Created

    MQ->>N: 22. Various Events
    N->>C: 23. Send Notifications

    Note over S: Shipping Service continuously updates delivery status
    S->>MQ: 24. Shipping Status Updates
    MQ->>N: 25. Status Update Events
    N->>C: 26. Status Notifications
```

## 서비스 간 통신 패턴

```mermaid
graph LR
    subgraph "Synchronous Communication (REST/gRPC)"
        A[API Gateway] -->|HTTP/REST| B[User Service]
        A -->|HTTP/REST| C[Product Service]
        A -->|HTTP/REST| D[Order Service]
    end

    subgraph "Asynchronous Communication (Event-Driven)"
        E[Order Service] -->|Event| F[Message Queue]
        G[Payment Service] -->|Event| F
        H[Shipping Service] -->|Event| F
        F -->|Subscribe| I[Notification Service]
        F -->|Subscribe| H
        F -->|Subscribe| E
    end

    style F fill:#F5A623
```

## 데이터베이스 스키마 구조

```mermaid
erDiagram
    USERS ||--o{ ORDERS : places
    USERS {
        uuid id PK
        string email
        string password_hash
        string name
        string phone
        timestamp created_at
        timestamp updated_at
    }

    PRODUCTS ||--o{ ORDER_ITEMS : contains
    PRODUCTS {
        uuid id PK
        string name
        text description
        decimal price
        int stock_quantity
        string category
        timestamp created_at
        timestamp updated_at
    }

    ORDERS ||--|{ ORDER_ITEMS : contains
    ORDERS ||--|| PAYMENTS : has
    ORDERS ||--|| SHIPPING : has
    ORDERS {
        uuid id PK
        uuid user_id FK
        string status
        decimal total_amount
        timestamp created_at
        timestamp updated_at
    }

    ORDER_ITEMS {
        uuid id PK
        uuid order_id FK
        uuid product_id FK
        int quantity
        decimal price
        decimal subtotal
    }

    PAYMENTS {
        uuid id PK
        uuid order_id FK
        string payment_method
        string status
        decimal amount
        string transaction_id
        timestamp processed_at
    }

    SHIPPING {
        uuid id PK
        uuid order_id FK
        string tracking_number
        string status
        string carrier
        string address
        timestamp estimated_delivery
        timestamp delivered_at
    }
```

## 서비스별 상세 책임

### 1. API Gateway
- **역할**: 단일 진입점, 라우팅, 인증/인가
- **기술**: Kong, AWS API Gateway, or Spring Cloud Gateway
- **기능**:
  - JWT 토큰 검증
  - Rate Limiting
  - Request/Response 변환
  - 로드 밸런싱

### 2. User Service
- **역할**: 사용자 관리 및 인증
- **데이터베이스**: PostgreSQL
- **API 엔드포인트**:
  - POST /api/users/register
  - POST /api/users/login
  - GET /api/users/profile
  - PUT /api/users/profile
  - POST /api/users/logout

### 3. Product Service
- **역할**: 상품 카탈로그 관리
- **데이터베이스**: PostgreSQL + Redis (캐싱)
- **API 엔드포인트**:
  - GET /api/products
  - GET /api/products/:id
  - POST /api/products (관리자)
  - PUT /api/products/:id (관리자)
  - DELETE /api/products/:id (관리자)
  - GET /api/products/search

### 4. Order Service
- **역할**: 주문 생성 및 관리
- **데이터베이스**: PostgreSQL
- **이벤트 발행**: OrderCreated, OrderConfirmed, OrderCancelled
- **API 엔드포인트**:
  - POST /api/orders
  - GET /api/orders/:id
  - GET /api/orders/user/:userId
  - PUT /api/orders/:id/cancel

### 5. Payment Service
- **역할**: 결제 처리
- **데이터베이스**: PostgreSQL
- **외부 연동**: Stripe, PayPal
- **이벤트 발행**: PaymentSuccess, PaymentFailed, RefundProcessed
- **API 엔드포인트**:
  - POST /api/payments/process
  - GET /api/payments/:orderId
  - POST /api/payments/:id/refund

### 6. Shipping Service
- **역할**: 배송 관리 및 추적
- **데이터베이스**: PostgreSQL
- **외부 연동**: 택배사 API
- **이벤트 발행**: ShippingCreated, ShippingInTransit, ShippingDelivered
- **API 엔드포인트**:
  - POST /api/shipping
  - GET /api/shipping/:orderId
  - PUT /api/shipping/:id/status

### 7. Notification Service
- **역할**: 알림 발송
- **외부 연동**: SendGrid (Email), Twilio (SMS)
- **이벤트 구독**: 모든 주요 이벤트
- **기능**:
  - 주문 확인 이메일
  - 결제 완료 알림
  - 배송 상태 업데이트
  - 프로모션 알림

## 주요 이벤트 정의

### OrderCreated
```json
{
  "eventType": "OrderCreated",
  "orderId": "uuid",
  "userId": "uuid",
  "items": [...],
  "totalAmount": 150000,
  "timestamp": "2025-12-05T10:00:00Z"
}
```

### PaymentSuccess
```json
{
  "eventType": "PaymentSuccess",
  "orderId": "uuid",
  "paymentId": "uuid",
  "amount": 150000,
  "paymentMethod": "card",
  "timestamp": "2025-12-05T10:01:00Z"
}
```

### ShippingStatusUpdated
```json
{
  "eventType": "ShippingStatusUpdated",
  "orderId": "uuid",
  "trackingNumber": "1234567890",
  "status": "in_transit",
  "location": "Seoul Distribution Center",
  "timestamp": "2025-12-05T15:00:00Z"
}
```

## 배포 아키텍처

```mermaid
graph TB
    subgraph "Load Balancer"
        LB[Load Balancer<br/>Nginx/AWS ALB]
    end

    subgraph "Kubernetes Cluster"
        subgraph "Gateway Namespace"
            GW1[Gateway Pod 1]
            GW2[Gateway Pod 2]
        end

        subgraph "Services Namespace"
            US1[User Service Pod 1]
            US2[User Service Pod 2]
            PS1[Product Service Pod 1]
            PS2[Product Service Pod 2]
            OS1[Order Service Pod 1]
            OS2[Order Service Pod 2]
        end

        subgraph "Infrastructure"
            REDIS[Redis Cluster]
            KAFKA[Kafka Cluster]
        end
    end

    subgraph "Managed Services"
        RDS[(RDS PostgreSQL<br/>Multi-AZ)]
        S3[S3 Storage]
    end

    LB --> GW1
    LB --> GW2

    GW1 --> US1
    GW1 --> US2
    GW1 --> PS1
    GW1 --> PS2
    GW1 --> OS1
    GW1 --> OS2

    US1 --> RDS
    PS1 --> RDS
    PS1 --> REDIS
    OS1 --> RDS
    OS1 --> KAFKA

    style LB fill:#4A90E2
    style REDIS fill:#F5A623
    style KAFKA fill:#F5A623
```

## 보안 고려사항

1. **인증/인가**
   - JWT 토큰 기반 인증
   - API Gateway에서 중앙 집중식 인증
   - 서비스 간 통신: mTLS

2. **데이터 보안**
   - 민감 정보 암호화 (비밀번호, 결제 정보)
   - HTTPS/TLS 통신
   - 데이터베이스 암호화

3. **네트워크 보안**
   - VPC 내부 서비스 격리
   - Security Group 설정
   - DDoS 방어

## 모니터링 및 로깅

```mermaid
graph LR
    A[Microservices] --> B[Prometheus]
    A --> C[ELK Stack]
    A --> D[Jaeger<br/>Distributed Tracing]

    B --> E[Grafana<br/>Dashboards]
    C --> E
    D --> E

    style E fill:#4A90E2
```

### 주요 메트릭
- API 응답 시간
- 에러율
- 처리량 (TPS)
- 데이터베이스 연결 풀
- 메시지 큐 대기 시간

## 확장성 전략

1. **수평 확장**: Kubernetes HPA를 통한 Pod Auto-scaling
2. **데이터베이스**: Read Replica, Sharding
3. **캐싱**: Redis를 통한 데이터 캐싱
4. **CDN**: 정적 리소스 배포
5. **비동기 처리**: 메시지 큐를 통한 부하 분산

## 기술 스택

- **언어**: Java/Spring Boot, Node.js, or Go
- **API Gateway**: Kong, AWS API Gateway
- **데이터베이스**: PostgreSQL
- **캐시**: Redis
- **메시지 큐**: RabbitMQ 또는 Apache Kafka
- **컨테이너**: Docker
- **오케스트레이션**: Kubernetes
- **모니터링**: Prometheus, Grafana, ELK
- **CI/CD**: GitHub Actions, Jenkins
