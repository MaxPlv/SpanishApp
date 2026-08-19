# Как выложить это на github.com/MaxPlv/SpanishApp

Репозиторий уже создан, коммит подготовлен. Осталось два шага.

## 1. Залить файлы

**Вариант А — двойной клик.** Запусти `subir a GitHub.command` в этой папке.
Он сам всё закоммитит и зальёт. Если macOS ругнётся, что файл из непроверенного
источника — правый клик по нему → «Открыть».

Если git попросит логин и пароль: логин `MaxPlv`, вместо пароля нужен токен.
Взять его тут: https://github.com/settings/tokens?type=beta
→ Generate new token → Only select repositories → SpanishApp
→ Permissions → Repository permissions → Contents: **Read and write**.

**Вариант Б — мышкой, без терминала.** Открой https://github.com/MaxPlv/SpanishApp
→ ссылка «uploading an existing file» → выдели в этой папке все файлы (Cmd+A),
кроме `subir a GitHub.command`, и перетащи в окно браузера → Commit changes.

## 2. Включить публикацию

1. https://github.com/MaxPlv/SpanishApp/settings/pages
2. Source: **Deploy from a branch** · Branch: **main** · папка **/ (root)** · **Save**
3. Через пару минут сайт откроется по адресу:

   **https://maxplv.github.io/SpanishApp/**

## 3. Поставить иконку на iPhone

Открой этот адрес **в Safari** (в Chrome такого пункта нет):
кнопка «Поделиться» → пролистать вниз → **«На экран «Домой»»** → Добавить.

Дальше приложение работает без интернета и без адресной строки.
Микрофон для проверки произношения тоже работает.

---

## Когда захочешь обновить

Заменил `index.html` — обязательно подними версию кэша в `sw.js`:
строка `const CACHE = 'espanol-a-diario-v1'` → `v2`.
Иначе телефон продолжит показывать старую версию из офлайн-кэша.

## Прогресс

Хранится на каждом устройстве отдельно. Перенос: вкладка «Прогресс» →
«Скачать прогресс» на одном, «Загрузить» на другом.
