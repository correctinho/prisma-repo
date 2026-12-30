-- Prazo de vencimento da fatura do empregador, por empresa (dias corridos após o fechamento do ciclo). Padrão 5.
ALTER TABLE "business_data" ADD COLUMN "invoice_due_days" INTEGER NOT NULL DEFAULT 5;
