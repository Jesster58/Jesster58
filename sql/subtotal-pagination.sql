-- PostgreSQL 18+ · https://www.postgresql.org/message-id/19800-2f4fc7fcfb9a17a1%40postgresql.org
-- Run the whole file in a fresh session. No permanent objects or data.
BEGIN;
CREATE TEMP TABLE sample (id integer PRIMARY KEY);
INSERT INTO sample VALUES (1), (2);
ANALYZE sample;

-- The join yields (1,1) and (2,2). CUBE adds four subtotals and one
-- grand total. The last three rows must be (NULL,1), (NULL,2), (NULL,NULL).
-- OFFSET 4 therefore selects a subtotal. A single sort key cannot order
-- those last three rows, even though the join keys were originally equal.
SET LOCAL enable_self_join_elimination = on;
SELECT a.id AS left_key, b.id AS right_key
FROM sample AS a JOIN sample AS b ON a.id = b.id
GROUP BY CUBE (a.id, b.id)
ORDER BY a.id NULLS LAST, b.id NULLS LAST
LIMIT 1 OFFSET 4;

-- Control. Compare both results against the expected (NULL,1).
-- For the plans, place EXPLAIN (COSTS OFF) before each SELECT.
SET LOCAL enable_self_join_elimination = off;
SELECT a.id AS left_key, b.id AS right_key
FROM sample AS a JOIN sample AS b ON a.id = b.id
GROUP BY CUBE (a.id, b.id)
ORDER BY a.id NULLS LAST, b.id NULLS LAST
LIMIT 1 OFFSET 4;
ROLLBACK;
