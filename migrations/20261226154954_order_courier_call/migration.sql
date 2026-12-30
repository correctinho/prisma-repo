-- AlterTable
ALTER TABLE "ecommerce_orders" ADD COLUMN     "courier_called_at" TIMESTAMP(3),
ADD COLUMN     "preparation_deadline" TIMESTAMP(3);

-- Pedidos que já tinham a corrida aberta antes desta mudança: marca o momento em que o entregador foi chamado
UPDATE "ecommerce_orders" o
SET "courier_called_at" = COALESCE(o."confirmed_at", o."updated_at")
WHERE o."status" IN ('PREPARING', 'IN_TRANSIT', 'DELIVERED')
  AND EXISTS (SELECT 1 FROM "deliveries" d WHERE d."ecommerce_order_uuid" = o."uuid" AND d."external_delivery_id" IS NOT NULL);
