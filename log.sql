-- Keep a log of any SQL queries you execute as you solve the mystery.
-- Читаю отчёт с места преступления
SELECT description FROM crime_scene_reports
WHERE year = 2025 AND month = 7 AND day = 28
AND street = 'Humphrey Street';
-- Читаю интервью, где упоминается пекарня
SELECT name, transcript FROM interviews WHERE year = 2025 AND month = 7 AND day = 28 AND transcript LIKE '%bakery%';
-- Смотрю, какие машины были на парковке пекарни с 10:15 до 10:25
SELECT hour, minute, activity, license_plate FROM bakery_security_logs WHERE year = 2025 AND month = 7 AND day = 28 AND hour = 10 AND minute >= 15 AND minute <= 25;
-- Смотрю снятия наличных в банкомате на Leggett Street
SELECT account_number, amount FROM atm_transactions WHERE year = 2025 AND month = 7 AND day = 28 AND atm_location = 'Leggett Street' AND transaction_type = 'withdraw';
-- Нахожу людей, которые есть и в записях парковки, и в списке банкомата
SELECT DISTINCT people.name, people.phone_number, people.passport_number, people.license_plate FROM people JOIN bank_accounts ON bank_accounts.person_id = people.id WHERE people.license_plate IN (SELECT license_plate FROM bakery_security_logs WHERE year = 2025 AND month = 7 AND day = 28 AND hour = 10 AND minute >= 15 AND minute <= 25 AND activity = 'exit') AND bank_accounts.account_number IN (SELECT account_number FROM atm_transactions WHERE year = 2025 AND month = 7 AND day = 28 AND atm_location = 'Leggett Street' AND transaction_type = 'withdraw');
-- Ищу короткие звонки (меньше минуты) 28 июля среди подозреваемых
SELECT caller, receiver, duration FROM phone_calls WHERE year = 2025 AND month = 7 AND day = 28 AND duration < 60 AND caller IN ('(367) 555-5533', '(770) 555-1861', '(829) 555-5269', '(389) 555-5198');
-- Ищу самый ранний рейс из Fiftyville 29 июля
SELECT flights.id, flights.hour, flights.minute, origin.city AS origin_city, destination.city AS destination_city FROM flights JOIN airports AS origin ON flights.origin_airport_id = origin.id JOIN airports AS destination ON flights.destination_airport_id = destination.id WHERE flights.year = 2025 AND flights.month = 7 AND flights.day = 29 AND origin.city = 'Fiftyville' ORDER BY flights.hour, flights.minute LIMIT 1;
-- Проверяю, кто из Bruce и Diana летел рейсом 36
SELECT people.name, people.phone_number FROM people JOIN passengers ON passengers.passport_number = people.passport_number WHERE passengers.flight_id = 36 AND people.name IN ('Bruce', 'Diana');
-- Нахожу сообщника: владельца номера, которому звонил Bruce
SELECT name, phone_number FROM people WHERE phone_number = '(375) 555-8161';
