WITH transaksi AS (
  SELECT id AS id_transaksi, date, client_id, card_id, amount, use_chip, merchant_city, merchant_state
  FROM `abstract-block-385512.mandiri_sekuritas.transactions_data`
  WHERE errors IS NULL AND amount > 0
),
cards AS (
  SELECT id AS card_id, card_brand, card_type
  FROM `abstract-block-385512.mandiri_sekuritas.cards_data`
),
users AS (
  SELECT id AS client_id, current_age, address, gender
  FROM `abstract-block-385512.mandiri_sekuritas.users_data`
)

SELECT
  a.id_transaksi, a.date, a.client_id, a.card_id, a.amount, a.use_chip, a.merchant_city, a.merchant_state,
  b.card_brand, b.card_type,
  c.current_age,
  TRIM(REGEXP_REPLACE(REGEXP_REPLACE(c.address, r'\d+', ''), r'\s+', ' ')) AS street_name,
  c.gender
FROM transaksi a
LEFT JOIN cards b  ON a.card_id   = b.card_id
LEFT JOIN users c  ON a.client_id = c.client_id;