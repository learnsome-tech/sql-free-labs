CREATE TABLE loose (n INTEGER);
INSERT INTO loose VALUES (42), ('banana');

SELECT n, typeof(n) FROM loose;
