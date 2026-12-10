SET search_path TO author_catalog, public;

-- Число действующих публикаций и средняя цена по площадкам
WITH platform_stats AS (
    SELECT p.platform_id, COUNT(*) AS publication_count,
           ROUND(AVG(h.price), 2) AS avg_price_rub
    FROM publication AS p
    INNER JOIN price_history AS h ON h.publication_id = p.publication_id
    WHERE p.currency_code = '643'
      AND p.published_on <= DATE '2026-10-27'
      AND (p.removed_on IS NULL OR p.removed_on > DATE '2026-10-27')
      AND h.valid_from = (
          SELECT MAX(h2.valid_from)
          FROM price_history AS h2
          WHERE h2.publication_id = p.publication_id
            AND h2.valid_from BETWEEN p.published_on AND DATE '2026-10-27'
      )
    GROUP BY p.platform_id
    HAVING COUNT(*) >= 2
)
SELECT pl.name AS platform, ps.publication_count, ps.avg_price_rub
FROM platform_stats AS ps
INNER JOIN platform AS pl ON pl.platform_id = ps.platform_id
ORDER BY ps.publication_count DESC, pl.platform_id;

-- Книги в действующих промоакциях
SELECT pr.name AS promotion, COALESCE(pl.name, 'Сайт автора') AS venue,
       b.title AS book, bp.discount_pct, pr.ends_on
FROM promotion AS pr
INNER JOIN book_promotion AS bp ON bp.promotion_id = pr.promotion_id
INNER JOIN book AS b ON b.book_id = bp.book_id
LEFT JOIN platform AS pl ON pl.platform_id = pr.platform_id
WHERE DATE '2026-10-27' BETWEEN pr.starts_on AND pr.ends_on
ORDER BY pr.ends_on, pr.promotion_id, b.book_id;

-- История цен и величина изменения цены публикации
SELECT h.valid_from,
       LEAD(h.valid_from, 1, p.removed_on) OVER price_window AS valid_to,
       h.price,
       h.price - LAG(h.price) OVER price_window AS price_change
FROM price_history AS h
INNER JOIN publication AS p ON p.publication_id = h.publication_id
WHERE h.publication_id = 1
  AND h.valid_from >= p.published_on
  AND (p.removed_on IS NULL OR h.valid_from < p.removed_on)
WINDOW price_window AS (PARTITION BY h.publication_id ORDER BY h.valid_from)
ORDER BY h.valid_from;
