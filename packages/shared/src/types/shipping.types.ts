export interface Shipping {
  id: string;
  orderId: string;
  trackingNumber: string;
  carrier: string;
  status: ShippingStatus;
  estimatedDelivery?: Date;
  deliveredAt?: Date;
  createdAt: Date;
  updatedAt: Date;
}

export enum ShippingStatus {
  PENDING = 'pending',
  PROCESSING = 'processing',
  SHIPPED = 'shipped',
  IN_TRANSIT = 'in_transit',
  OUT_FOR_DELIVERY = 'out_for_delivery',
  DELIVERED = 'delivered',
  FAILED = 'failed',
}

export interface CreateShippingDto {
  orderId: string;
  carrier: string;
  estimatedDelivery?: Date;
}

export interface UpdateShippingStatusDto {
  status: ShippingStatus;
  trackingNumber?: string;
}
