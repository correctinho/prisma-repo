-- Suspensão manual das compras novas do pós-pago por empresa (feita pelo admin da Correct) e controle do lembrete de fatura vencida.
ALTER TABLE "business_data" ADD COLUMN "postpaid_suspended_at" TIMESTAMP(3),
ADD COLUMN "postpaid_suspended_reason" TEXT,
ADD COLUMN "postpaid_suspended_by" TEXT;

ALTER TABLE "employer_invoices" ADD COLUMN "overdue_reminded_at" TIMESTAMP(3);
