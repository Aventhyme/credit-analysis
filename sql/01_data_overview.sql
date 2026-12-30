-- ============================================
-- 01. ОБЗОР ДАННЫХ
-- Таблица: german_credit
-- Датасет: German Credit Risk
-- ============================================


-- 1. Общее количество записей
-- Проверить количество строк в таблице.
  select count(*) from german_credit;

-- 2. Проверка идентификатора record_id
-- Проверить количество заполненных значений.
  select count(record_id) from german_credit;
-- Проверить количество уникальных значений.
  select count(distinct record_id) from german_credit;
-- Посмотреть минимальное и максимальное значение.
  select min(record_id), max(record_id) from german_credit;

-- 3. Изучение структуры таблицы
-- Посмотреть содержимое таблицы.
  select * from german_credit;

-- 4. Изучение категориальных признаков
-- Посмотреть уникальные значения и их количество для:
-- sex
  select distinct sex from german_credit;
  select count(distinct sex) from german_credit;
-- job
  select distinct job from german_credit;
  select count(distinct job) from german_credit;
-- housing
  select distinct housing from german_credit;
  select count(distinct housing) from german_credit;
-- saving_accounts
  select distinct saving_accounts from german_credit;
  select count(distinct saving_accounts) from german_credit;
-- checking_account
  select distinct checking_account from german_credit;
  select count(distinct checking_account) from german_credit;
-- purpose
  select distinct purpose from german_credit;
  select count(distinct purpose) from german_credit;


-- 5. Изучение числовых признаков
-- Для age, credit_amount и duration определить:
-- минимальное значение;
-- максимальное значение;
-- среднее значение.
  select min(age), max(age), avg(age) from german_credit;
  select min(credit_amount), max(credit_amount), avg(credit_amount) from german_credit;
  select min(duration), max(duration), avg(duration) from german_credit

-- 6. Распределение категориальных признаков
-- Посчитать количество записей для каждой категории:
-- sex
  select sex, count(*) from german_credit group by sex;
-- job
  select job, count(*) from german_credit group by job;
-- housing
  select housing, count(*) from german_credit group by housing;
-- saving_accounts
  select saving_accounts, count(*) from german_credit group by saving_accounts;
-- checking_account
  select checking_account, count(*) from german_credit group by checking_account;
-- purpose
  select purpose, count(*) from german_credit group by purpose;
-- 7. Табличное распределение категориальных признаком checking_account и saving_accounts
- saving_accounts — сбережения
Категория	Количество	Доля
little	     603	    60,3%
moderate	   103	    10,3%
rich	       48	      4,8%
quite rich	 63	      6,3%
NA	         183	    18,3%
Итого	       1000	    100%
2. checking_account — текущий счёт
Категория	Количество	Доля
little	     274	    27,4%
moderate	   269	    26,9%
rich	       63	      6,3%
NA	         394	    39,4%
Итого	       1000	    100%
