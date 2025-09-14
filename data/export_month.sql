COPY (
  SELECT payment_id, customer_id, amount, payment_date
  FROM payment
  WHERE payment_date >= DATE '2024-01-01'
    AND payment_date <  DATE '2024-02-01'
) TO 'C:/export/payment_2024_01.parquet' (FORMAT PARQUET);