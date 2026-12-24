-- AlterEnum
-- This migration adds more than one value to an enum.
-- With PostgreSQL versions 11 and earlier, this is not possible
-- in a single migration. This can be worked around by creating
-- multiple migrations, each migration adding only one value to
-- the enum.


ALTER TYPE "DeliveryStatus" ADD VALUE 'ON_HOLD';
ALTER TYPE "DeliveryStatus" ADD VALUE 'IN_PROGRESS';
ALTER TYPE "DeliveryStatus" ADD VALUE 'GROUPED';

-- AlterTable
ALTER TABLE "deliveries" ADD COLUMN     "last_event_at" TIMESTAMP(3);

-- CreateTable
CREATE TABLE "delivery_webhook_events" (
    "uuid" TEXT NOT NULL,
    "event_id" TEXT NOT NULL,
    "request_id" TEXT NOT NULL,
    "status_code" TEXT,
    "status_label" TEXT,
    "stop_id" TEXT,
    "event_at" TIMESTAMP(3),
    "payload" JSONB NOT NULL,
    "delivery_uuid" TEXT,
    "received_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "delivery_webhook_events_pkey" PRIMARY KEY ("uuid")
);

-- CreateIndex
CREATE UNIQUE INDEX "delivery_webhook_events_event_id_key" ON "delivery_webhook_events"("event_id");

-- CreateIndex
CREATE INDEX "delivery_webhook_events_request_id_idx" ON "delivery_webhook_events"("request_id");
