-- Pós-pago inativo nunca foi ativado: não pode ter saldo (o limite entra na ativação, com extrato).
-- Itens criados antes desta regra nasciam com o valor do grupo e a ativação não gerava extrato.
UPDATE "user_item" ui
SET "balance" = 0
FROM "items" it
WHERE it."uuid" = ui."item_uuid"
  AND it."item_category" = 'pos_pago'
  AND ui."status" = 'inactive'
  AND ui."balance" <> 0;
