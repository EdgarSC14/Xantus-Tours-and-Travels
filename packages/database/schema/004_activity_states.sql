ALTER TABLE activities ADD COLUMN state TEXT NOT NULL DEFAULT 'ciudad-de-mexico';

UPDATE activities SET state = 'ciudad-de-mexico' WHERE state IS NULL OR state = '';
