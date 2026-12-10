BEGIN;
SET LOCAL search_path TO author_catalog, public;

INSERT INTO country (country_code, alpha2, name)
VALUES ('643', 'RU', 'Россия');

INSERT INTO language (language_code, alpha3, name)
VALUES ('ru', 'rus', 'русский'), ('en', 'eng', 'английский');

INSERT INTO currency (currency_code, alpha3, name)
VALUES ('643', 'RUB', 'российский рубль'), ('840', 'USD', 'доллар США');

INSERT INTO genre_group (name)
VALUES ('Фэнтези'), ('Фантастика');

INSERT INTO genre (group_id, name)
VALUES (1, 'Тёмное фэнтези'), (2, 'Космическая фантастика');

INSERT INTO book_status (name)
VALUES ('В работе'), ('Завершена');

INSERT INTO platform_type (name)
VALUES ('Читальня с подпиской'), ('Магазин электронных книг');

INSERT INTO book
    (title, blurb, character_count, word_count, original_language_code, created_on)
VALUES
    ('Пепел северных врат', 'Страж возвращается к разрушенным вратам.', 412000, 68500, 'ru', '2025-02-01'),
    ('Город без теней', 'В городе исчезают тени.', 356000, 59200, 'ru', '2025-08-01'),
    ('Станция «Лагранж»', 'Экипаж станции получает сигнал бедствия.', 120000, 20000, 'ru', '2025-11-20');

INSERT INTO book_description (book_id, language_code, title, blurb)
VALUES (1, 'en', 'Ashes of the Northern Gates', 'A guard returns to the ruined gates.');

INSERT INTO book_genre (book_id, genre_id, is_primary)
VALUES (1, 1, true), (1, 2, false), (2, 1, true), (3, 2, true);

INSERT INTO status_history (book_id, valid_from, status_id)
VALUES (1, '2025-02-01', 1), (2, '2025-08-01', 1), (3, '2026-03-05', 2);

INSERT INTO platform (name, type_id, url, country_code, interface_language_code)
VALUES
    ('Author.Today', 1, 'https://author.today/', '643', 'ru'),
    ('Литрес: Самиздат', 2, 'https://selfpub.ru/', '643', 'ru'),
    ('Amazon KDP', 2, 'https://kdp.amazon.com/', NULL, 'en');

INSERT INTO publication
    (book_id, platform_id, language_code, url, published_on, removed_on, currency_code)
VALUES
    (1, 1, 'ru', 'https://catalog.example/book/1', '2025-03-01', NULL, '643'),
    (1, 2, 'ru', 'https://catalog.example/book/2', '2026-01-15', NULL, '643'),
    (1, 3, 'en', 'https://catalog.example/book/3', '2026-02-20', NULL, '840'),
    (2, 1, 'ru', 'https://catalog.example/book/4', '2025-09-01', NULL, '643'),
    (3, 2, 'ru', 'https://catalog.example/book/5', '2026-03-05', '2026-09-01', '643');

INSERT INTO price_history (publication_id, valid_from, price)
VALUES
    (1, '2025-03-01', 0), (1, '2025-12-20', 149),
    (1, '2026-10-01', 99), (1, '2026-11-01', 149),
    (2, '2026-01-15', 249), (3, '2026-02-20', 3.99),
    (4, '2025-09-01', 79), (5, '2026-03-05', 99);

INSERT INTO promotion (name, banner_text, starts_on, ends_on, platform_id)
VALUES
    ('Осенняя распродажа', 'Осенняя распродажа', '2026-10-01', '2026-10-31', 1),
    ('Неделя фантастики', 'Неделя фантастики', '2026-10-24', '2026-10-30', NULL),
    ('Зимняя акция', 'Зимняя акция', '2025-12-01', '2025-12-15', 1);

INSERT INTO book_promotion (book_id, promotion_id, discount_pct)
VALUES (1, 1, 33), (2, 1, 20), (3, 2, NULL), (2, 3, 15);

COMMIT;
