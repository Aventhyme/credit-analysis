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
