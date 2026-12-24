-- AlterTable
ALTER TABLE "ecommerce_orders" ADD COLUMN     "destination_address_uuid" TEXT;

-- AddForeignKey
ALTER TABLE "ecommerce_orders" ADD CONSTRAINT "ecommerce_orders_destination_address_uuid_fkey" FOREIGN KEY ("destination_address_uuid") REFERENCES "addresses"("uuid") ON DELETE SET NULL ON UPDATE CASCADE;
