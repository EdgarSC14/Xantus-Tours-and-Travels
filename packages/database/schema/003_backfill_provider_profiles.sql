PRAGMA foreign_keys = ON;

INSERT INTO provider_profiles (id, user_id, business_name, contact_email)
SELECT
  'prov_' || id,
  id,
  trim(name || ' ' || last_name),
  email
FROM users
WHERE role = 'PROVIDER'
  AND id NOT IN (SELECT user_id FROM provider_profiles);
