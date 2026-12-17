-- 1. ПРОВЕРКА ССЫЛОЧНОЙ ЦЕЛОСТНОСТИ

SELECT
    constraint_name,
    table_name,
    constraint_type
FROM information_schema.table_constraints
WHERE table_name = 'books'
AND constraint_type = 'FOREIGN KEY';

-- 2. НАРУШЕНИЕ ССЫЛОЧНОЙ ЦЕЛОСТНОСТИ

INSERT INTO authors
(surname, first_name, patronymic, birth_date, nationality, occupation)
VALUES
('Тестов', 'Тест', 'Тестович', '1990-01-01',
 'Русский', 'Писатель');


ALTER TABLE books
DROP CONSTRAINT fk_books_authors;


INSERT INTO books
(author_id, title, publication_year, page_count, publisher)
VALUES
(-999999, 'Тестовая книга', 2025, 100,
 'Тестовое издательство');



-- 3. ЛЕВОСТОРОННЕЕ СОЕДИНЕНИЕ 
SELECT
    authors.author_id,
    authors.surname,
    authors.first_name,
    authors.patronymic,
    books.book_id,
    books.title,
    books.publication_year,
    books.page_count,
    books.publisher
FROM authors
LEFT JOIN books
ON authors.author_id = books.author_id;



-- 4. ПРАВОСТОРОННЕЕ СОЕДИНЕНИЕ 
SELECT
    authors.author_id,
    authors.surname,
    authors.first_name,
    authors.patronymic,
    books.book_id,
    books.title,
    books.publication_year,
    books.page_count,
    books.publisher
FROM authors
RIGHT JOIN books
ON authors.author_id = books.author_id;

-- 5. СИММЕТРИЧНОЕ СОЕДИНЕНИЕ 

SELECT
    authors.author_id,
    authors.surname,
    authors.first_name,
    books.book_id,
    books.title
FROM authors
INNER JOIN books
ON authors.author_id = books.author_id;



-- 6. ПОЛНОЕ ВНЕШНЕЕ СОЕДИНЕНИЕ 

SELECT
    authors.author_id,
    authors.surname,
    authors.first_name,
    books.book_id,
    books.title
FROM authors
FULL OUTER JOIN books
ON authors.author_id = books.author_id;



-- 7. ВЫЯВЛЕНИЕ НАРУШЕНИЯ ССЫЛОЧНОЙ ЦЕЛОСТНОСТИ

SELECT
    authors.author_id,
    authors.surname,
    authors.first_name,
    books.book_id,
    books.title
FROM authors
FULL OUTER JOIN books
ON authors.author_id = books.author_id
WHERE authors.author_id IS NULL
   OR books.book_id IS NULL;

-- 8. ВОССТАНОВЛЕНИЕ ССЫЛОЧНОЙ ЦЕЛОСТНОСТИ

DELETE FROM books
WHERE author_id = -999999
AND title = 'Тестовая книга';


ALTER TABLE books
ADD CONSTRAINT fk_books_authors
FOREIGN KEY (author_id)
REFERENCES authors(author_id)
ON UPDATE CASCADE
ON DELETE CASCADE;


DELETE FROM authors
WHERE surname = 'Тестов'
AND first_name = 'Тест'
AND patronymic = 'Тестович';



-- 9. ПРОВЕРКА ВОССТАНОВЛЕНИЯ ССЫЛОЧНОЙ ЦЕЛОСТНОСТИ

SELECT
    constraint_name,
    table_name,
    constraint_type
FROM information_schema.table_constraints
WHERE table_name = 'books'
AND constraint_type = 'FOREIGN KEY';
