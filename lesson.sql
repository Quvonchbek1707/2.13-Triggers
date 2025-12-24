CREATE TABLE students(
    id INT,
    name VARCHAR(50)
);

INSERT INTO students(id, name) VALUES
(1, 'Ali'),
(2, 'Sara'),
(3, 'Omar'),
(4, 'Lina'),
(5, 'Hassan'),
(6, 'Mina'),
(7, 'Reza'),
(8, 'Nina'),
(9, 'Karim'),
(10, 'Aisha');

CREATE OR REPLACE FUNCTION log_delete()
RETURNS TRIGGER AS $$
BEGIN
INSERT INTO logs(table_name, deleted_data, deleted_by)
VALUES (
TG_TABLE_NAME,
row_to_json(OLD),
current_user);
RETURN OLD;
END;
LANGUAGE plpgsql;

CREATE TRIGGER delete_trigger
AFTER DELETE ON students
FOR EACH ROW
EXECUTE FUNCTION log_delete();

SELECT * FROM logs ORDER BY deleted_at DESC;

DELETE FROM students WHERE id = 1;
DELETE FROM students WHERE id = 3;
DELETE FROM students WHERE id = 5;
DELETE FROM students WHERE id = 2;

SELECT * FROM logs ORDER BY deleted_at DESC;
