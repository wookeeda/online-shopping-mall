export enum OrderStatus {
  PENDING = 'pending',
  CONFIRMED = 'confirmed',
  PROCESSING = 'processing',
  SHIPPED = 'shipped',
  DELIVERED = 'delivered',
  CANCELLED = 'cancelled',
  REFUNDED = 'refunded',
}

export const ORDER_STATUS_LABELS: Record<OrderStatus, string> = {
  [OrderStatus.PENDING]: '결제 대기',
  [OrderStatus.CONFIRMED]: '주문 확인',
  [OrderStatus.PROCESSING]: '상품 준비중',
  [OrderStatus.SHIPPED]: '배송중',
  [OrderStatus.DELIVERED]: '배송 완료',
  [OrderStatus.CANCELLED]: '주문 취소',
  [OrderStatus.REFUNDED]: '환불 완료',
};
