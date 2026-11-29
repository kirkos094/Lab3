ALTER TABLE Subscription
DROP CONSTRAINT IF EXISTS subscription_reader_id_fkey;

ALTER TABLE Subscription
DROP CONSTRAINT IF EXISTS fk_subscription_reader;
INSERT INTO Readers (reader_id, last_name, first_name, middle_name, birth_date, passport_data, address, phone)
VALUES (50, 'Новиков', 'Павел', 'Сергеевич', '1995-03-10', '4511 998877', 'г. Москва, ул. Мира, д. 5', '+79039998877')
ON CONFLICT (reader_id) DO NOTHING;

INSERT INTO Subscription (reader_id, book_id, issue_date, loan_term, return_mark)
VALUES (999, 115, '2026-11-01', 14, FALSE);
SELECT *
FROM Readers r
LEFT JOIN Subscription s ON r.reader_id = s.reader_id;

SELECT *
FROM Readers r
RIGHT JOIN Subscription s ON r.reader_id = s.reader_id;

DELETE FROM Subscription WHERE reader_id = 999;
ALTER TABLE Subscription
ADD CONSTRAINT fk_subscription_reader
FOREIGN KEY (reader_id) REFERENCES Readers (reader_id)
ON UPDATE CASCADE
ON DELETE CASCADE;