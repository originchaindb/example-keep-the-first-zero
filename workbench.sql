-- Keep the first zero
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.zones (id TEXT PRIMARY KEY, code TEXT, town TEXT);

INSERT INTO unishop.zones VALUES ('A', '007', 'Bay'), ('B', '07', 'Hill'), ('C', '700', 'Lake');

SELECT id, code
FROM unishop.zones
ORDER BY id;

SELECT town
FROM unishop.zones
WHERE code = '007';
