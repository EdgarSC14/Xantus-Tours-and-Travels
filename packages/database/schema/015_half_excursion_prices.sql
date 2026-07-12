-- ponytail: direct mass update; preserve historical orders untouched.
UPDATE excursions
SET
  adult_price = CAST(ROUND(COALESCE(adult_price, 0) * 0.5, 0) AS INTEGER),
  child_price = CASE
    WHEN child_price IS NULL THEN NULL
    ELSE CAST(ROUND(child_price * 0.5, 0) AS INTEGER)
  END
WHERE status = 'Activo';
