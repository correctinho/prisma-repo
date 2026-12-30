-- Conferência diária de caixa (saldo do banco digitado pelo financeiro x saldo esperado pelo sistema).
CREATE TABLE "cash_reconciliations" (
    "uuid" TEXT NOT NULL,
    "reference_date" DATE NOT NULL,
    "bank_balance" INTEGER NOT NULL,
    "expected_balance" INTEGER NOT NULL,
    "difference" INTEGER NOT NULL,
    "breakdown" JSONB NOT NULL,
    "checked_by" TEXT NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "note" TEXT,
    "explained_by" TEXT,
    "explained_at" TIMESTAMP(3),

    CONSTRAINT "cash_reconciliations_pkey" PRIMARY KEY ("uuid"),
    CONSTRAINT "cash_reconciliations_bank_balance_nonneg" CHECK ("bank_balance" >= 0)
);

CREATE INDEX "cash_reconciliations_reference_date_idx" ON "cash_reconciliations"("reference_date");
