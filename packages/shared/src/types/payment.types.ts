import { PaymentMethod, PaymentStatus } from '../constants/payment-methods';

export interface Payment {
  id: string;
  orderId: string;
  amount: number;
  method: PaymentMethod;
  status: PaymentStatus;
  transactionId?: string;
  processedAt?: Date;
  createdAt: Date;
  updatedAt: Date;
}

export interface CreatePaymentDto {
  orderId: string;
  amount: number;
  method: PaymentMethod;
}

export interface ProcessPaymentDto {
  paymentId: string;
  transactionId: string;
}
