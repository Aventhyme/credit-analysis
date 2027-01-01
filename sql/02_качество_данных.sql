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

-- ============================================
-- 02. ПРОВЕРКА КАЧЕСТВА ДАННЫХ
-- Таблица: german_credit
-- ============================================

-- 1. Проверка пропущенных значений (SQL NULL)

SELECT COUNT(*) FROM german_credit WHERE record_id IS NULL;
SELECT COUNT(*) FROM german_credit WHERE age IS NULL;
SELECT COUNT(*) FROM german_credit WHERE sex IS NULL;
SELECT COUNT(*) FROM german_credit WHERE job IS NULL;
SELECT COUNT(*) FROM german_credit WHERE housing IS NULL;
SELECT COUNT(*) FROM german_credit WHERE saving_accounts IS NULL;
SELECT COUNT(*) FROM german_credit WHERE checking_account IS NULL;
SELECT COUNT(*) FROM german_credit WHERE credit_amount IS NULL;
SELECT COUNT(*) FROM german_credit WHERE duration IS NULL;
SELECT COUNT(*) FROM german_credit WHERE purpose IS NULL;


-- 2. Проверка повторяющихся идентификаторов

SELECT COUNT(DISTINCT record_id)
FROM german_credit;


-- 3. Проверка полностью совпадающих записей
-- record_id исключён из проверки.

SELECT age, sex, job, housing, saving_accounts,
       checking_account, credit_amount, duration, purpose,
       COUNT(*)
FROM german_credit
GROUP BY age, sex, job, housing, saving_accounts,
         checking_account, credit_amount, duration, purpose
HAVING COUNT(*) > 1;


-- 4. Проверка числовых признаков
-- Возраст
SELECT MIN(age), MAX(age), AVG(age) FROM german_credit;

-- Сумма кредита
SELECT MIN(credit_amount), MAX(credit_amount), AVG(credit_amount) FROM german_credit;

-- Продолжительность кредита
SELECT MIN(duration), MAX(duration), AVG(duration) FROM german_credit;

-- 5. Проверка допустимых категорий
SELECT sex FROM german_credit WHERE sex NOT IN ('male', 'female');
SELECT job FROM german_credit WHERE job NOT IN (0, 1, 2, 3);
SELECT housing FROM german_credit WHERE housing NOT IN ('free', 'own', 'rent');
SELECT saving_accounts FROM german_credit WHERE saving_accounts NOT IN ('NA', 'little', 'moderate', 'rich', 'quite rich');
SELECT checking_account FROM german_credit WHERE checking_account NOT IN ('NA', 'little', 'moderate', 'rich');
SELECT purpose FROM german_credit
WHERE purpose NOT IN (
    'repairs', 'education', 'radio/TV', 'vacation/others',
    'business', 'domestic appliances', 'furniture/equipment', 'car'
);
