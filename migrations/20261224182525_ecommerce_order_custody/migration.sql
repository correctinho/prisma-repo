-- CreateEnum
CREATE TYPE "EcommerceOrderCustodyStatus" AS ENUM ('HELD', 'RELEASED', 'REFUNDED');

-- AlterEnum
ALTER TYPE "EcommerceOrderStatus" ADD VALUE 'AWAITING_STORE_CONFIRMATION';

-- AlterTable
ALTER TABLE "ecommerce_orders" ADD COLUMN     "cancel_reason" TEXT,
ADD COLUMN     "canceled_at" TIMESTAMP(3),
ADD COLUMN     "confirmation_deadline" TIMESTAMP(3),
ADD COLUMN     "confirmed_at" TIMESTAMP(3);

-- CreateTable
CREATE TABLE "ecommerce_order_custody" (
    "uuid" TEXT NOT NULL,
    "ecommerce_order_uuid" TEXT NOT NULL,
    "transaction_uuid" TEXT NOT NULL,
    "user_item_uuid" TEXT NOT NULL,
    "amount_held" INTEGER NOT NULL,
    "status" "EcommerceOrderCustodyStatus" NOT NULL DEFAULT 'HELD',
    "held_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "released_at" TIMESTAMP(3),
    "refunded_at" TIMESTAMP(3),

    CONSTRAINT "ecommerce_order_custody_pkey" PRIMARY KEY ("uuid")
);

-- CreateIndex
CREATE UNIQUE INDEX "ecommerce_order_custody_ecommerce_order_uuid_key" ON "ecommerce_order_custody"("ecommerce_order_uuid");

-- AddForeignKey
ALTER TABLE "ecommerce_order_custody" ADD CONSTRAINT "ecommerce_order_custody_ecommerce_order_uuid_fkey" FOREIGN KEY ("ecommerce_order_uuid") REFERENCES "ecommerce_orders"("uuid") ON DELETE RESTRICT ON UPDATE CASCADE;
