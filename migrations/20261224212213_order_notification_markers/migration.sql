-- AlterTable
ALTER TABLE "ecommerce_orders" ADD COLUMN     "confirmation_reminder_sent_at" TIMESTAMP(3),
ADD COLUMN     "stuck_alert_sent_at" TIMESTAMP(3);
