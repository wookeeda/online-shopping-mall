export enum PaymentMethod {
  CREDIT_CARD = 'credit_card',
  DEBIT_CARD = 'debit_card',
  BANK_TRANSFER = 'bank_transfer',
  PAYPAL = 'paypal',
  KAKAO_PAY = 'kakao_pay',
  NAVER_PAY = 'naver_pay',
}

export enum PaymentStatus {
  PENDING = 'pending',
  PROCESSING = 'processing',
  COMPLETED = 'completed',
  FAILED = 'failed',
  REFUNDED = 'refunded',
}

export const PAYMENT_METHOD_LABELS: Record<PaymentMethod, string> = {
  [PaymentMethod.CREDIT_CARD]: '신용카드',
  [PaymentMethod.DEBIT_CARD]: '체크카드',
  [PaymentMethod.BANK_TRANSFER]: '계좌이체',
  [PaymentMethod.PAYPAL]: 'PayPal',
  [PaymentMethod.KAKAO_PAY]: '카카오페이',
  [PaymentMethod.NAVER_PAY]: '네이버페이',
};
