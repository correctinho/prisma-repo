-- AlterTable
ALTER TABLE "user_item" ADD COLUMN     "cycle_limit" INTEGER,
ADD COLUMN     "next_cycle_limit" INTEGER;

-- Preenchimento dos pós-pagos já existentes: o limite vigente passa a ser o valor do grupo
-- (é o que a virada de ciclo já aplicava); sem grupo, usa o saldo atual como melhor estimativa.
UPDATE "user_item" ui
SET "cycle_limit" = COALESCE(
    (SELECT bg."value" FROM "benefit_groups" bg WHERE bg."uuid" = ui."group_uuid"),
    ui."balance"
)
FROM "items" it
WHERE it."uuid" = ui."item_uuid"
  AND it."item_category" = 'pos_pago'
  AND ui."status" IN ('active', 'blocked');
