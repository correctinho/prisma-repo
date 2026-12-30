-- Crédito manual pelo admin da Correct (conta da Correct -> carteira Correct do usuário), com extrato nos dois lados.
ALTER TYPE "UserItemEventType" ADD VALUE 'MANUAL_CREDIT';
ALTER TYPE "CorrectAccountEventType" ADD VALUE 'MANUAL_CREDIT_SENT';

CREATE TYPE "ManualCreditReason" AS ENUM ('PARTNER_PAYMENT', 'BONUS', 'ERROR_CORRECTION', 'OTHER');
CREATE TYPE "ManualCreditStatus" AS ENUM ('PENDING_APPROVAL', 'COMPLETED', 'REJECTED');

CREATE TABLE "manual_credits" (
    "uuid" TEXT NOT NULL,
    "user_info_uuid" TEXT NOT NULL,
    "user_item_uuid" TEXT,
    "amount" INTEGER NOT NULL,
    "reason" "ManualCreditReason" NOT NULL,
    "description" TEXT NOT NULL,
    "status" "ManualCreditStatus" NOT NULL,
    "created_by" TEXT NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "decided_by" TEXT,
    "decided_at" TIMESTAMP(3),
    "reject_reason" TEXT,
    "completed_at" TIMESTAMP(3),

    CONSTRAINT "manual_credits_pkey" PRIMARY KEY ("uuid"),
    CONSTRAINT "manual_credits_amount_positive" CHECK ("amount" > 0)
);

CREATE INDEX "manual_credits_status_idx" ON "manual_credits"("status");
CREATE INDEX "manual_credits_user_info_uuid_idx" ON "manual_credits"("user_info_uuid");

ALTER TABLE "user_item_history" ADD COLUMN "related_manual_credit_uuid" TEXT;
ALTER TABLE "correct_account_history" ADD COLUMN "related_manual_credit_uuid" TEXT;

ALTER TABLE "user_item_history" ADD CONSTRAINT "user_item_history_related_manual_credit_uuid_fkey" FOREIGN KEY ("related_manual_credit_uuid") REFERENCES "manual_credits"("uuid") ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE "correct_account_history" ADD CONSTRAINT "correct_account_history_related_manual_credit_uuid_fkey" FOREIGN KEY ("related_manual_credit_uuid") REFERENCES "manual_credits"("uuid") ON DELETE SET NULL ON UPDATE CASCADE;
