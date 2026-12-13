-- Regression test for exact high-precision NUMERIC terms buckets.

CREATE EXTENSION IF NOT EXISTS pg_search;
SET paradedb.enable_aggregate_custom_scan TO on;

DROP TABLE IF EXISTS numeric_terms_exact CASCADE;
CREATE TABLE numeric_terms_exact (
    id BIGINT PRIMARY KEY,
    body TEXT,
    value NUMERIC
);

INSERT INTO numeric_terms_exact VALUES
    (1, 'first value', 10),
    (2, 'nearby value', 10.000000000000000001);

CREATE INDEX numeric_terms_exact_idx ON numeric_terms_exact USING paradedb (id, body, value);

SELECT pdb.agg('{"terms": {"field": "value", "order": {"_key": "asc"}, "size": 10}}'::jsonb)
FROM numeric_terms_exact
WHERE body @@@ pdb.all();

DROP TABLE numeric_terms_exact CASCADE;
