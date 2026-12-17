-- AlterTable
ALTER TABLE "correct_account" ADD COLUMN     "singleton" BOOLEAN NOT NULL DEFAULT true;

-- AlterTable
ALTER TABLE "correct_admin" ADD COLUMN     "is_active" BOOLEAN NOT NULL DEFAULT true;

-- CreateIndex
CREATE UNIQUE INDEX "correct_account_singleton_key" ON "correct_account"("singleton");


-- Sem este CHECK, uma segunda linha com singleton = false passaria pelo índice único
ALTER TABLE "correct_account" ADD CONSTRAINT "correct_account_singleton_check" CHECK ("singleton");
