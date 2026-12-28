# GRIZZLEDBEAR

> Rails-платформа для серии MTB-гонок **«GRIZZLEDBEAR»**: лендинги этапов, регистрация участников, админка для организаторов и публичное API для онлайн-трансляции результатов.

[![Ruby](https://img.shields.io/badge/Ruby-3.2.2-CC342D?logo=ruby&logoColor=white)](.ruby-version)
[![Rails](https://img.shields.io/badge/Rails-7.0-CC0000?logo=rubyonrails&logoColor=white)](Gemfile)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-%3E%3D13-4169E1?logo=postgresql&logoColor=white)](config/database.yml)
[![Vite](https://img.shields.io/badge/Vite-5-646CFF?logo=vite&logoColor=white)](vite.config.ts)
[![TailwindCSS](https://img.shields.io/badge/TailwindCSS-3-38B2AC?logo=tailwindcss&logoColor=white)](tailwind.config.js)
[![Deploy: Kamal](https://img.shields.io/badge/Deploy-Kamal-informational)](config/deploy.yml)
[![License](https://img.shields.io/badge/License-MIT-yellow.svg)](#лицензия)

---

## Содержание

- [О проекте](#о-проекте)
- [Гонки сезона](#гонки-сезона)
- [Основные возможности](#основные-возможности)
- [Технологический стек](#технологический-стек)
- [Структура проекта](#структура-проекта)
- [Быстрый старт](#быстрый-старт)
- [Переменные окружения](#переменные-окружения)
- [Полезные команды](#полезные-команды)
- [Публичное API онлайн-трансляции](#публичное-api-онлайн-трансляции)
- [Админ-панель](#админ-панель)
- [Деплой](#деплой)
- [Лицензия](#лицензия)

---

## О проекте

**Grizzledbear** — сайт, который обслуживает весь цикл проведения гонок велоклуба «GRIZZLEDBEAR»: от анонса этапа и приёма заявок до показа live-результатов зрителям в день старта.

Сайт объединяет несколько самостоятельных серий соревнований (каждая — отдельный `kind` модели `Event`), общую форму регистрации участников и приём снимков результатов от судейского АРМ («Малахит») для публичной трансляции на сайте.

## Гонки сезона

| Гонка | Контроллер | Описание |
|---|---|---|
| Крути педали | `requests` (`/pedal-storm`) | Многоэтапная серия, приём заявок |
| Пролог «Седой медведь» | `prolog` | Пролог марафона |
| Седой медведь (марафон) | `marathon` | Флагманский марафон клуба |
| Мала-хит Дети | `malachite/kids` | Детские заезды |
| Мала-хит | `malachite` | XCO-гонка |
| Мала-хит Трейл | `malachite_run` | Трейловый забег |
| Downhill «Мала-хит» | `downhill` | Спуск |
| Незамерзайка | `never_freeze` | Зимняя гонка |

Список и порядок гонок на главной странице настраиваются в `app/controllers/home_controller.rb`.

## Основные возможности

- **Лендинги этапов** — отдельная страница под каждую гонку сезона со своим дизайном и секциями.
- **Онлайн-регистрация участников** — форма заявки с Turbo Streams (список участников и счётчики обновляются без перезагрузки страницы), валидация email/телефона/даты рождения, группировка по командам.
- **Админ-панель** (`/admin`) — модерация заявок: подтверждение оплаты, одобрение, фильтрация и поиск (Ransack), экспорт в Excel (Caxlsx), пагинация (Kaminari).
- **Публичная трансляция результатов** (`/live`, `/api/v1/*`) — приём снимков результатов от судейского АРМ по токену и выдача их сайту/зрителям в реальном времени (JSON API + демо-страница).
- **Календарь следующего сезона** и блок «ближайшая гонка» на главной.
- **Страница команды**, обработка ошибок (`404`/`422`/`500`) и режим техобслуживания (`MAINTENANCE_MODE`).

## Технологический стек

**Backend**
- Ruby 3.2.2 / Rails 7.0
- PostgreSQL + Active Record
- Redis
- Puma (+ Thruster для продакшена)
- Ransack · Kaminari · Caxlsx · data_migrate

**Frontend**
- Vite + `vite_rails`
- Hotwire: Turbo (Drive/Streams) + Stimulus
- Tailwind CSS (+ Forms, Typography, Aspect-ratio, Line-clamp), Preline UI, Sass
- Font Awesome, набор шрифтов (`Barlow Condensed`, `Exo 2`, `Inter`, `Oswald`, `Russo One`)

**Инфраструктура**
- Docker / Kamal (деплой), Dotenv, Bootsnap, Sprockets

## Структура проекта

```
app/
├── controllers/       # Лендинги гонок, регистрация, live-трансляция, admin/*
├── models/            # Event, Category, Request
├── views/             # ERB-шаблоны по каждой гонке
├── javascript/         # Stimulus-контроллеры
├── frontend/          # Vite entry points
└── assets/            # Tailwind/Sass стили, изображения

config/
├── routes.rb          # Маршруты всех гонок и API
├── deploy.yml          # Конфигурация Kamal
└── vite.json           # Конфигурация Vite для Rails

db/
├── migrate/            # Миграции
└── seeds.rb            # Сидинг тестовых событий/категорий

readme.txt              # Полная спецификация публичного Live API
```

## Быстрый старт

### Предварительные требования

- Ruby `3.2.2` (см. `.ruby-version`)
- Node.js `18.19.1` (см. `.tool-versions`)
- PostgreSQL
- Redis
- Yarn/NPM

### Установка

```bash
# 1. Клонировать репозиторий
git clone git@github.com:kkrasilov/grizzledbear.git
cd grizzledbear

# 2. Установить зависимости
bundle install
npm install

# 3. Настроить переменные окружения
cp .env.example .env
# отредактировать .env под себя

# 4. Подготовить базу данных
bin/rails db:prepare

# 5. Запустить проект в режиме разработки
bin/dev
```

`bin/dev` поднимает одновременно (см. `Procfile.dev`):
- `web` — Rails сервер
- `css` — Tailwind watcher
- `vite` — Vite dev server

Приложение будет доступно на `http://localhost:3000`.

## Переменные окружения

| Переменная | Назначение | По умолчанию |
|---|---|---|
| `ADMIN_USERNAME` | Логин HTTP Basic для `/admin` | `admin` |
| `ADMIN_PASSWORD` | Пароль HTTP Basic для `/admin` | `admin` |
| `MAINTENANCE_MODE` | Включить страницу техобслуживания | `false` |
| `EMAIL` | Контактный email, отображаемый на сайте | — |
| `LIVE_API_SERVER` | Адрес сервера live-трансляции по умолчанию | — |
| `LIVE_API_KEY` | Публичный ключ трансляции по умолчанию | — |
| `LIVE_API_REFRESH` | Интервал обновления демо-страницы `/live`, мс | `5000` |
| `RAILS_MASTER_KEY` | Ключ для `config/credentials.yml.enc` (прод) | — |

Полный пример — в [`.env.example`](.env.example).

## Полезные команды

```bash
bin/rails db:prepare        # создать/мигрировать базу
bin/rails db:seed           # заполнить тестовыми данными
bin/rails tailwindcss:watch # пересборка стилей
bin/vite dev                # Vite dev-сервер
bin/rails console           # Rails console
bundle exec rubocop         # линтинг Ruby
npx eslint .                # линтинг JS
```

## Публичное API онлайн-трансляции

Сайт отдаёт результаты гонки в реальном времени через JSON API, которые принимают снимки от судейского АРМ. Полная спецификация, формат данных и примеры запросов — в [`readme.txt`](readme.txt).

Коротко:

| Метод | Адрес | Назначение |
|---|---|---|
| `GET` | `/api/v1/live/:slug` | Полный снимок результатов трансляции |
| `GET` | `/api/v1/live/:slug/categories` | Список групп/категорий |
| `GET` | `/api/v1/live/:slug/categories/:id` | Результаты и таблица кругов одной группы |
| `GET` | `/api/v1/live/:slug/laps` | Таблица кругов |
| `GET` | `/api/v1/live/:slug/feed` | Лента последних отсечек |
| `GET` | `/api/v1/health` | Проверка доступности |
| `PUT` | `/api/v1/ingest/:slug` | Приём снимка от судейского АРМ (авторизация по токену) |

Демо-страница трансляции доступна на `/live`.

## Админ-панель

Доступна по адресу `/admin` и защищена HTTP Basic Auth (`ADMIN_USERNAME` / `ADMIN_PASSWORD`). Позволяет:

- просматривать и фильтровать заявки участников (Ransack);
- отмечать оплату и одобрять заявки;
- удалять заявки;
- экспортировать списки в Excel.

## Деплой

Проект настроен на деплой через **[Kamal](https://kamal-deploy.org/)** и Docker:

```bash
bin/kamal setup   # первичный деплой
bin/kamal deploy  # обновление
bin/kamal console # app exec rails console
bin/kamal logs    # логи
```

Конфигурация — в [`config/deploy.yml`](config/deploy.yml), сборка образа — в [`Dockerfile`](Dockerfile).

## Лицензия

Проект распространяется без явно указанной лицензии. Свяжитесь с автором перед использованием кода в сторонних проектах.

---

<div align="center">

Сделано для велоклуба **«Горный Ветер»**

</div>
