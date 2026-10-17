SELECT name,
       stock,
       price_cents * stock AS stock_value_cents
FROM products
ORDER BY stock_value_cents DESC
LIMIT 5;
