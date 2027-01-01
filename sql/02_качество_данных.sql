-- ============================================
-- 02. ПРОВЕРКА КАЧЕСТВА ДАННЫХ
-- Таблица: german_credit
-- ============================================

-- 1. Проверка пропущенных значений (NULL)
-- Цель: определить количество SQL NULL в каждом столбце.
-- record_id
SELECT COUNT(*) FROM german_credit WHERE record_id IS NULL;
-- age
SELECT COUNT(*) FROM german_credit WHERE age IS NULL;
-- sex
SELECT COUNT(*) FROM german_credit WHERE sex IS NULL;
-- job
SELECT COUNT(*) FROM german_credit WHERE job IS NULL;
-- housing
SELECT COUNT(*) FROM german_credit WHERE housing IS NULL;
-- saving_accounts
SELECT COUNT(*) FROM german_credit WHERE saving_accounts IS NULL;
-- checking_account
SELECT COUNT(*) FROM german_credit WHERE checking_account IS NULL;
-- credit_amount
SELECT COUNT(*) FROM german_credit WHERE credit_amount IS NULL;
-- duration
SELECT COUNT(*) FROM german_credit WHERE duration IS NULL;
-- purpose
SELECT COUNT(*) FROM german_credit WHERE purpose IS NULL;

-- 2. Проверка повторяющихся идентификаторов
-- Цель: определить, встречаются ли одинаковые record_id.
SELECT COUNT(DISTINCT record_id) FROM german_credit;

-- 3. Проверка полностью совпадающих записей
-- Цель: найти строки с одинаковыми значениями всех признаков,
-- исключая технический идентификатор record_id.
SELECT age, sex, job, housing, saving_accounts, checking_account, credit_amount, duration, purpose, COUNT(*)
FROM german_credit
GROUP BY age, sex, job, housing, saving_accounts, checking_account, credit_amount, duration, purpose
HAVING COUNT(*) > 1;
