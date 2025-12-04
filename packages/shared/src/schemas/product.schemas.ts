import { z } from 'zod';

export const createProductSchema = z.object({
  name: z.string().min(2, '상품명은 최소 2자 이상이어야 합니다'),
  description: z.string().min(10, '상품 설명은 최소 10자 이상이어야 합니다'),
  price: z.number().positive('가격은 0보다 커야 합니다'),
  stock: z.number().int().min(0, '재고는 0 이상이어야 합니다'),
  category: z.string().min(1, '카테고리를 선택해주세요'),
  images: z.array(z.string().url()).optional(),
});

export const updateProductSchema = createProductSchema.partial();

export const productSearchSchema = z.object({
  query: z.string().optional(),
  category: z.string().optional(),
  minPrice: z.number().positive().optional(),
  maxPrice: z.number().positive().optional(),
  page: z.number().int().positive().default(1),
  limit: z.number().int().positive().max(100).default(20),
  sortBy: z.enum(['price', 'name', 'createdAt']).default('createdAt'),
  sortOrder: z.enum(['asc', 'desc']).default('desc'),
});

export type CreateProductInput = z.infer<typeof createProductSchema>;
export type UpdateProductInput = z.infer<typeof updateProductSchema>;
export type ProductSearchInput = z.infer<typeof productSearchSchema>;
