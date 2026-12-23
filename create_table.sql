-- Спринт 1. Пример таблицы students для проекта «Цифровая Академия»
-- Если вам назначена другая сущность, название и поля нужно заменить
-- по вашему README.md в папке database/scripts/entities/<table>/.

CREATE TABLE IF NOT EXISTS students (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'Уникальный идентификатор студента',
    first_name VARCHAR(100) NOT NULL COMMENT 'Имя студента',
    last_name VARCHAR(100) NOT NULL COMMENT 'Фамилия студента',
    birth_date DATE NULL COMMENT 'Дата рождения',
    email VARCHAR(255) NOT NULL COMMENT 'Электронная почта',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Дата создания записи',

    PRIMARY KEY (id),
    UNIQUE KEY uq_students_email (email)
)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_unicode_ci
COMMENT = 'Студенты Цифровой Академии';
