-- Lançamentos manuais na conta da Correct (tarifas, impostos, entradas por fora do sistema).
CREATE TYPE "CorrectAccountEntryDirection" AS ENUM ('EXPENSE', 'ENTRY');
CREATE TYPE "CorrectAccountEntryReason" AS ENUM ('BANK_FEE', 'TAX', 'SERVICE_COST', 'OTHER_EXPENSE', 'EXTERNAL_DEPOSIT', 'BANK_YIELD', 'BANK_REFUND', 'OTHER_ENTRY');

CREATE TABLE "correct_account_entries" (
    "uuid" TEXT NOT NULL,
    "direction" "CorrectAccountEntryDirection" NOT NULL,
    "reason" "CorrectAccountEntryReason" NOT NULL,
    "amount" INTEGER NOT NULL,
    "description" TEXT NOT NULL,
    "reference_date" DATE NOT NULL,
    "created_by" TEXT NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "correct_account_entries_pkey" PRIMARY KEY ("uuid"),
    CONSTRAINT "correct_account_entries_amount_positive" CHECK ("amount" > 0)
);

CREATE INDEX "correct_account_entries_created_at_idx" ON "correct_account_entries"("created_at");

ALTER TABLE "correct_account_history" ADD COLUMN "related_entry_uuid" TEXT;
ALTER TABLE "correct_account_history" ADD CONSTRAINT "correct_account_history_related_entry_uuid_fkey" FOREIGN KEY ("related_entry_uuid") REFERENCES "correct_account_entries"("uuid") ON DELETE RESTRICT ON UPDATE CASCADE;
