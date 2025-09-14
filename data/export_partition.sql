COPY (
  SELECT *,
         EXTRACT(YEAR  FROM payment_date)::INT  AS year,
         EXTRACT(MONTH FROM payment_date)::INT AS month
  FROM payment
) TO 'C:/export/payment_partitioned/' (FORMAT PARQUET, PARTITION_BY (year, month));