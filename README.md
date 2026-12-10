# ConferenceRoom API


Серверное REST API для бронирования конференц-залов на PHP и Yii2. API принимает и возвращает JSON; отдельный пользовательский фронтенд не входит в проект.

## Файлы репозитория

- [Скачать исходный архив проекта](ConferenceRoom_API_source.zip) и распаковать на сервере.
- [Пояснительная записка](Poyasnitelnaya_zapiska.docx) · [Руководство администратора](Rukovodstvo_administratora.docx) · [Объединённый документ](Пояснительная%20записка%20и%20руководство%20администратора.docx).
- Postman: [коллекция запросов](ConferenceRoom_API.postman_collection.json) и [окружение учебного сервера](ConferenceRoom_Server.postman_environment.json).
- База: [структура SQL](database-schema.sql) (без пользовательских данных) · [обновление существующей БД](upgrade-existing.sql).
- [Отчёт тестирования API](api-test-results.json).

## Развёртывание

Подробные шаги приведены в [руководстве администратора](Rukovodstvo_administratora.docx). Кратко: установите зависимости Composer, задайте параметры подключения к MariaDB/MySQL и секрет JWT в локальной конфигурации, затем выполните миграции Yii2 командой `php yii migrate --interactive=0`. Не размещайте секреты, пароли и пользовательские данные в публичном репозитории.

## Проверка учебного сервера

Базовый адрес API: https://k-kokovihin.xn--80ahdri7a.site/api  
Проверочный GET-запрос, список залов: https://k-kokovihin.xn--80ahdri7a.site/api/halls

Проект поддерживает регистрацию и вход, просмотр залов и операции с бронированиями. Защищённые методы используют Bearer JWT. Примеры запросов и проверок есть в коллекции Postman.
