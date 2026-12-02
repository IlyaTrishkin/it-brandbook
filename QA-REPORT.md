# QA Report — IT. Brandbook v1.0.1

[English](#english) | [Русский](#русский)

## English

### Release information

- Project: IT. Brandbook
- Version: 1.0.1
- Release type: Maintenance
- Stability: Stable with known limitations
- Publication status: In preparation

### Implemented changes

- Updated the home-page version label.
- Added localized GitHub card descriptions.
- Removed the undefined GitHub card text.
- Reworked Social Preview diamond pattern rendering.
- Updated release metadata and cache-busting tokens.
- Prepared a portable Windows installer.
- Prepared bilingual project documentation.
- Added licensing and Git configuration files.

### Previous automated checks

The following results were recorded during the original
v1.0.1 build verification:

| Check | Result |
| --- | --- |
| JavaScript syntax, 5 files | PASS |
| HTML local references, 9 pages | PASS |
| SVG/XML validation, 56 files | PASS |
| PNG decoding, 16 files | PASS |
| ZIP integrity, 4 archives | PASS |
| Release metadata | PASS |
| Home-page content assertions | PASS |
| Independent CairoSVG diamond rendering | PASS |

These results describe the original build verification
and are not a new comprehensive test of the current
publication package.

### Publication preparation checks

| Check | Result |
| --- | --- |
| Portable Windows installer | PASS |
| Local website startup | PASS |
| Basic sensitive-data scan | PASS |
| Git line-ending normalization | PASS |
| Git whitespace validation | PASS at last check |
| Third-party asset licensing | PENDING |
| GitHub Pages deployment | PENDING |

The sensitive-data scan was preliminary and does not
constitute a comprehensive security audit.

### Manual acceptance

| Check | Result |
| --- | --- |
| General website operation | Accepted by user |
| Social Preview diamond pattern | FAIL |
| English Social Preview generation | FAIL |
| Full browser regression testing | NOT PERFORMED |
| Comprehensive accessibility testing | NOT PERFORMED |

Independent SVG rendering passed, but the diamond
pattern defect remains reproducible in the browser.

### Known issues

#### QA-001 — Social Preview diamond pattern

- Status: Open
- Actual result: Diamond pattern is not displayed correctly.
- Expected result: Diamond pattern is visible in Social Preview.
- Target version: 1.0.2

#### QA-002 — English Social Preview

- Status: Open
- Actual result: English Social Preview generation does not work correctly.
- Expected result: English Social Preview is generated correctly.
- Target version: 1.0.2

### Release decision

Version 1.0.1 has been accepted by the project owner
for publication with the two documented functional
limitations.

The known defects are deferred to version 1.0.2.

This decision does not imply that all possible tests
have passed or that third-party licensing has been
fully verified.

---

## Русский

### Информация о релизе

- Проект: ИТ. Брендбук
- Версия: 1.0.1
- Тип релиза: корректирующий
- Стабильность: стабильная с известными ограничениями
- Статус публикации: на этапе подготовки

### Реализованные изменения

- Обновлено обозначение версии на главной странице.
- Добавлены локализованные описания карточки GitHub.
- Устранено отображение undefined в карточке GitHub.
- Переработан механизм отображения ромбов в Social Preview.
- Обновлены метаданные релиза и версии кеширования.
- Подготовлен переносимый установщик для Windows.
- Подготовлена двуязычная документация проекта.
- Добавлены лицензии и конфигурационные файлы Git.

### Предыдущие автоматизированные проверки

Следующие результаты зафиксированы при первоначальной
проверке сборки v1.0.1:

| Проверка | Результат |
| --- | --- |
| Синтаксис JavaScript, 5 файлов | ПРОЙДЕНА |
| Локальные ссылки HTML, 9 страниц | ПРОЙДЕНА |
| Валидация SVG/XML, 56 файлов | ПРОЙДЕНА |
| Декодирование PNG, 16 файлов | ПРОЙДЕНА |
| Целостность ZIP, 4 архива | ПРОЙДЕНА |
| Метаданные релиза | ПРОЙДЕНА |
| Содержимое главной страницы | ПРОЙДЕНА |
| Независимый рендеринг ромбов в CairoSVG | ПРОЙДЕНА |

Результаты относятся к первоначальной проверке сборки
и не являются повторным комплексным тестированием
текущего комплекта публикации.

### Проверки подготовки к публикации

| Проверка | Результат |
| --- | --- |
| Переносимый установщик Windows | ПРОЙДЕНА |
| Локальный запуск сайта | ПРОЙДЕНА |
| Базовый поиск конфиденциальных данных | ПРОЙДЕНА |
| Нормализация окончаний строк Git | ПРОЙДЕНА |
| Проверка форматирования Git | ПРОЙДЕНА при последней проверке |
| Лицензирование сторонних ресурсов | ОЖИДАЕТСЯ |
| Развёртывание GitHub Pages | ОЖИДАЕТСЯ |

Поиск конфиденциальных данных носил предварительный
характер и не является полноценным аудитом безопасности.

### Ручная приёмка

| Проверка | Результат |
| --- | --- |
| Общая работоспособность сайта | ПРИНЯТА ПОЛЬЗОВАТЕЛЕМ |
| Паттерн с ромбами в Social Preview | НЕ ПРОЙДЕНА |
| Генерация английского Social Preview | НЕ ПРОЙДЕНА |
| Полное регрессионное тестирование в браузере | НЕ ПРОВОДИЛОСЬ |
| Комплексная проверка доступности | НЕ ПРОВОДИЛАСЬ |

Независимый рендеринг SVG прошёл успешно, однако
дефект отображения ромбов в браузере сохраняется.

### Известные дефекты

#### QA-001 — Паттерн с ромбами в Social Preview

- Статус: открыт.
- Фактический результат: паттерн отображается некорректно.
- Ожидаемый результат: паттерн отображается в Social Preview.
- Целевая версия исправления: 1.0.2.

#### QA-002 — Англоязычный Social Preview

- Статус: открыт.
- Фактический результат: генерация работает некорректно.
- Ожидаемый результат: корректная генерация английского Social Preview.
- Целевая версия исправления: 1.0.2.

### Решение о выпуске

Версия 1.0.1 принята владельцем проекта для публикации
с двумя документированными функциональными ограничениями.

Исправление известных дефектов перенесено в версию 1.0.2.

Данное решение не означает успешного прохождения всех
возможных проверок или завершения проверки лицензий
сторонних ресурсов.
