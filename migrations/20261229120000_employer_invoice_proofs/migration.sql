-- Comprovantes de pagamento de fatura enviados pelo empregador e quem confirmou o pagamento.
CREATE TYPE "InvoiceProofStatus" AS ENUM ('PENDING', 'APPROVED', 'REJECTED');

ALTER TABLE "employer_invoices" ADD COLUMN "paid_confirmed_by" TEXT;

CREATE TABLE "employer_invoice_proofs" (
    "uuid" TEXT NOT NULL,
    "invoice_uuid" TEXT NOT NULL,
    "business_info_uuid" TEXT NOT NULL,
    "file_path" TEXT NOT NULL,
    "file_name" TEXT NOT NULL,
    "mime_type" TEXT NOT NULL,
    "size_bytes" INTEGER NOT NULL,
    "status" "InvoiceProofStatus" NOT NULL DEFAULT 'PENDING',
    "uploaded_by" TEXT NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "reviewed_by" TEXT,
    "reviewed_at" TIMESTAMP(3),
    "reject_reason" TEXT,

    CONSTRAINT "employer_invoice_proofs_pkey" PRIMARY KEY ("uuid")
);

CREATE INDEX "employer_invoice_proofs_invoice_uuid_status_idx" ON "employer_invoice_proofs"("invoice_uuid", "status");

ALTER TABLE "employer_invoice_proofs" ADD CONSTRAINT "employer_invoice_proofs_invoice_uuid_fkey" FOREIGN KEY ("invoice_uuid") REFERENCES "employer_invoices"("uuid") ON DELETE RESTRICT ON UPDATE CASCADE;
