-- CreateTable
CREATE TABLE "employer_invoice_lines" (
    "uuid" TEXT NOT NULL,
    "invoice_uuid" TEXT NOT NULL,
    "transaction_uuid" TEXT NOT NULL,
    "user_info_uuid" TEXT NOT NULL,
    "employee_name" TEXT NOT NULL,
    "employee_document" TEXT NOT NULL,
    "employee_internal_code" TEXT,
    "item_name" TEXT NOT NULL,
    "store_name" TEXT,
    "sold_at" TIMESTAMP(3) NOT NULL,
    "amount" INTEGER NOT NULL,
    "refunded_at" TIMESTAMP(3),
    "refunded_amount" INTEGER,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "employer_invoice_lines_pkey" PRIMARY KEY ("uuid")
);

-- CreateIndex
CREATE UNIQUE INDEX "employer_invoice_lines_transaction_uuid_key" ON "employer_invoice_lines"("transaction_uuid");

-- CreateIndex
CREATE INDEX "employer_invoice_lines_invoice_uuid_idx" ON "employer_invoice_lines"("invoice_uuid");

-- CreateIndex
CREATE INDEX "employer_invoice_lines_user_info_uuid_idx" ON "employer_invoice_lines"("user_info_uuid");

-- AddForeignKey
ALTER TABLE "employer_invoice_lines" ADD CONSTRAINT "employer_invoice_lines_invoice_uuid_fkey" FOREIGN KEY ("invoice_uuid") REFERENCES "employer_invoices"("uuid") ON DELETE RESTRICT ON UPDATE CASCADE;
