import { z } from 'zod';

const addressSchema = z.object({
  street: z.string().min(5, '주소를 입력해주세요'),
  city: z.string().min(2, '도시를 입력해주세요'),
  state: z.string().min(2, '시/도를 입력해주세요'),
  zipCode: z.string().regex(/^\d{5}$/, '5자리 우편번호를 입력해주세요'),
  country: z.string().default('KR'),
});

export const createOrderSchema = z.object({
  items: z
    .array(
      z.object({
        productId: z.string().uuid('유효한 상품 ID가 아닙니다'),
        quantity: z.number().int().positive('수량은 1 이상이어야 합니다'),
      }),
    )
    .min(1, '최소 1개 이상의 상품을 선택해주세요'),
  shippingAddress: addressSchema,
});

export type CreateOrderInput = z.infer<typeof createOrderSchema>;
export type AddressInput = z.infer<typeof addressSchema>;
