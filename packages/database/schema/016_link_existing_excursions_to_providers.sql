-- ponytail: assign only unlinked rows; keeps existing provider ownership untouched.
WITH providers AS (
  SELECT id, ROW_NUMBER() OVER (ORDER BY id) AS idx
  FROM users
  WHERE role = 'PROVIDER' AND status = 'ACTIVE'
),
provider_count AS (
  SELECT COUNT(*) AS total FROM providers
),
ranked_excursions AS (
  SELECT id, ROW_NUMBER() OVER (ORDER BY id) AS idx
  FROM excursions
  WHERE provider_user_id IS NULL
)
UPDATE excursions
SET provider_user_id = (
  SELECT p.id
  FROM providers p, provider_count pc, ranked_excursions re
  WHERE re.id = excursions.id
    AND p.idx = ((re.idx - 1) % pc.total) + 1
)
WHERE provider_user_id IS NULL;
