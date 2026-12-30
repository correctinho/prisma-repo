-- Saque da carteira Correct (processo manual): pedido, extrato de reserva/estorno.
ALTER TYPE "UserItemEventType" ADD VALUE 'WITHDRAWAL_REQUESTED';
ALTER TYPE "UserItemEventType" ADD VALUE 'WITHDRAWAL_REVERSED';

CREATE TYPE "WithdrawalStatus" AS ENUM ('REQUESTED', 'PAID', 'REJECTED', 'CANCELLED');
CREATE TYPE "WithdrawalPixKeyType" AS ENUM ('CPF', 'EMAIL', 'PHONE', 'RANDOM');

CREATE TABLE "wallet_withdrawals" (
    "uuid" TEXT NOT NULL,
    "user_info_uuid" TEXT NOT NULL,
    "user_item_uuid" TEXT NOT NULL,
    "amount" INTEGER NOT NULL,
    "pix_key_type" "WithdrawalPixKeyType" NOT NULL,
    "pix_key" TEXT NOT NULL,
    "status" "WithdrawalStatus" NOT NULL,
    "requested_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "due_at" TIMESTAMP(3) NOT NULL,
    "decided_by" TEXT,
    "decided_at" TIMESTAMP(3),
    "reject_reason" TEXT,
    "paid_at" TIMESTAMP(3),
    "proof_path" TEXT,
    "proof_name" TEXT,
    "cancelled_at" TIMESTAMP(3),

    CONSTRAINT "wallet_withdrawals_pkey" PRIMARY KEY ("uuid"),
    CONSTRAINT "wallet_withdrawals_amount_positive" CHECK ("amount" > 0)
);

CREATE INDEX "wallet_withdrawals_status_idx" ON "wallet_withdrawals"("status");
CREATE INDEX "wallet_withdrawals_user_info_uuid_status_idx" ON "wallet_withdrawals"("user_info_uuid", "status");
-- Um único pedido em aberto por usuário, garantido pelo banco (além da trava na aplicação).
CREATE UNIQUE INDEX "wallet_withdrawals_one_open_per_user" ON "wallet_withdrawals"("user_info_uuid") WHERE "status" = 'REQUESTED';

-- Registro financeiro: não deixa apagar usuário ou carteira que tenham saque (RESTRICT).
ALTER TABLE "wallet_withdrawals" ADD CONSTRAINT "wallet_withdrawals_user_info_uuid_fkey" FOREIGN KEY ("user_info_uuid") REFERENCES "user_info"("uuid") ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE "wallet_withdrawals" ADD CONSTRAINT "wallet_withdrawals_user_item_uuid_fkey" FOREIGN KEY ("user_item_uuid") REFERENCES "user_item"("uuid") ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE "user_item_history" ADD COLUMN "related_withdrawal_uuid" TEXT;
ALTER TABLE "user_item_history" ADD CONSTRAINT "user_item_history_related_withdrawal_uuid_fkey" FOREIGN KEY ("related_withdrawal_uuid") REFERENCES "wallet_withdrawals"("uuid") ON DELETE SET NULL ON UPDATE CASCADE;
