WITH transaksi AS (
  SELECT
    t.id AS id_transaksi,
    t.date AS txn_ts,                    
    DATE(t.date) AS txn_date,                  
    t.client_id,
    t.card_id,
    t.amount,
    t.merchant_city,
    t.merchant_state
  FROM `abstract-block-385512.mandiri_sekuritas.transactions_data` t
  WHERE t.errors IS NULL
    AND t.amount > 0
),

cards AS (
  SELECT id AS card_id, card_brand
  FROM `abstract-block-385512.mandiri_sekuritas.cards_data`
),

users AS (
  SELECT
    id AS client_id,
    current_age,
    gender,
    address,
    latitude,
    longitude,
    credit_score
  FROM `abstract-block-385512.mandiri_sekuritas.users_data`
),

agg AS (
  SELECT
    t.client_id,
    COUNT(DISTINCT t.id_transaksi)                                        AS total_transaksi,
    SUM(t.amount)                                                         AS total_amount,
    MIN(t.txn_date)                                                       AS first_txn_date,
    MAX(t.txn_date)                                                       AS last_txn_date,
    DATE_DIFF(MAX(t.txn_date), MIN(t.txn_date), DAY)                      AS active_span_days,
    COUNT(DISTINCT t.card_id)                                             AS distinct_cards,
    COUNT(DISTINCT t.merchant_city)                                       AS distinct_cities,
    COUNT(DISTINCT t.merchant_state)                                      AS distinct_states
  FROM transaksi t
  GROUP BY t.client_id
),

fav_card AS (
  SELECT
    t.client_id,
    c.card_brand      AS favorite_card_brand,
    COUNT(*)          AS card_txn_count,
    SUM(t.amount)     AS card_total_amount,
    ROW_NUMBER() OVER (
      PARTITION BY t.client_id
      ORDER BY COUNT(*) DESC, SUM(t.amount) DESC
    ) AS rn
  FROM transaksi t
  JOIN cards c USING (card_id)
  GROUP BY t.client_id, c.card_brand
  QUALIFY rn = 1
),

fav_city AS (
  SELECT
    client_id,
    merchant_city AS favorite_city,
    COUNT(*) AS city_txn_count,
    SUM(amount) AS city_total_amount,
    ROW_NUMBER() OVER (
      PARTITION BY client_id
      ORDER BY COUNT(*) DESC, SUM(amount) DESC
    ) AS rn
  FROM transaksi
  GROUP BY client_id, merchant_city
  QUALIFY rn = 1
),

fav_state AS (
  SELECT
    client_id,
    merchant_state AS favorite_state,
    COUNT(*) AS state_txn_count,
    SUM(amount) AS state_total_amount,
    ROW_NUMBER() OVER (
      PARTITION BY client_id
      ORDER BY COUNT(*) DESC, SUM(amount) DESC
    ) AS rn
  FROM transaksi
  GROUP BY client_id, merchant_state
  QUALIFY rn = 1
)

SELECT
  a.client_id,

  u.current_age,
  u.gender,
  u.address,
  u.latitude,
  u.longitude,
  u.credit_score,

  a.total_transaksi,
  ROUND(a.total_amount, 2) as total_amount,
  a.first_txn_date,
  a.last_txn_date,
  a.active_span_days,
  a.distinct_cards,
  a.distinct_cities,
  a.distinct_states,

  fc.favorite_card_brand,
  fct.favorite_city,
  fst.favorite_state

FROM agg a
LEFT JOIN users     u   USING (client_id)
LEFT JOIN fav_card  fc  USING (client_id)
LEFT JOIN fav_city  fct USING (client_id)
LEFT JOIN fav_state fst USING (client_id)
ORDER BY a.total_amount DESC;