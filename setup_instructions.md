# 🚀 Инструкция по развертыванию MySQL + n8n

## 📋 Шаг 1: Подготовка файлов

Создайте папку проекта и поместите в нее файлы:

```bash
mkdir seo-automation
cd seo-automation
```

Создайте файлы:
- `docker-compose.yml` - конфигурация Docker
- `init.sql` - SQL скрипт инициализации БД

## 🐳 Шаг 2: Запуск Docker контейнеров

```bash
docker-compose up -d
```

Проверка статуса:
```bash
docker-compose ps
```

Вы должны увидеть два запущенных контейнера:
- `seo_mysql` - MySQL база данных
- `n8n_workflow` - n8n workflow engine

## 📊 Шаг 3: Проверка базы данных

Подключитесь к MySQL:

```bash
docker exec -it seo_mysql mysql -u n8n_user -pn8n_password123 games_db
```

Проверьте данные:
```sql
-- Просмотр игр
SELECT gameID, game_name, launch_enable FROM providers_games;

-- Просмотр SEO записей
SELECT game_id, lang_code, seo_title FROM providers_games_seo;

-- Выход
exit;
```

## 🔧 Шаг 4: Настройка n8n

### 4.1 Открыть n8n

Перейдите в браузере: **http://localhost:5678**

Логин: `admin`  
Пароль: `admin123`

### 4.2 Настроить MySQL подключение

1. Перейдите в **Settings** → **Credentials**
2. Нажмите **Add Credential**
3. Выберите **MySQL**
4. Заполните данные:

```
Host: mysql
Port: 3306
Database: games_db
User: n8n_user
Password: n8n_password123
```

5. Нажмите **Save**

### 4.3 Настроить OpenAI

1. В **Credentials** нажмите **Add Credential**
2. Выберите **OpenAI**
3. Введите ваш API ключ
4. Нажмите **Save**

## 📥 Шаг 5: Импорт workflow

1. В n8n перейдите на главную страницу
2. Нажмите **Import from File** или **Import from URL**
3. Загрузите JSON файл workflow
4. Убедитесь что все credentials настроены

## ▶️ Шаг 6: Запуск workflow

1. Откройте импортированный workflow
2. Проверьте все узлы (nodes)
3. Нажмите **Execute Workflow**
4. Наблюдайте за выполнением в реальном времени

## 🔍 Проверка результатов

После выполнения workflow проверьте данные:

```sql
-- Подключитесь к MySQL
docker exec -it seo_mysql mysql -u n8n_user -pn8n_password123 games_db

-- Проверьте SEO записи
SELECT 
    pgs.game_id,
    pg.game_name,
    pgs.lang_code,
    pgs.seo_title,
    pgs.created_at
FROM providers_games_seo pgs
JOIN providers_games pg ON pgs.game_id = pg.gameID
ORDER BY pgs.created_at DESC;
```

## ⚙️ Настройки workflow

### Изменить количество обрабатываемых игр

В узле **"Get Games"** измените LIMIT:
```sql
SELECT gameID, game_name, game_description 
FROM providers_games 
WHERE launch_enable = 1 
LIMIT 10  -- Измените это значение
```

### Изменить список языков

В узле **"Set Languages"** измените массив:
```javascript
["en", "es", "fr", "de", "it", "pt", "ru", "ja", "zh", "ko"]
```

### Настроить задержку между запросами

В узле **"Wait 2 Seconds"** измените время ожидания

## 🛠️ Полезные команды Docker

```bash
# Просмотр логов
docker-compose logs -f

# Просмотр логов только MySQL
docker-compose logs -f mysql

# Просмотр логов только n8n
docker-compose logs -f n8n

# Остановка контейнеров
docker-compose stop

# Запуск контейнеров
docker-compose start

# Полное удаление (с данными!)
docker-compose down -v

# Перезапуск
docker-compose restart
```

## 📊 Тестовые данные

В базе создано 10 тестовых игр:
1. Pharaoh's Fortune (SLOT001) - Egyptian theme
2. Ocean's Gold (SLOT002) - Underwater theme
3. Wild West Bandits (SLOT003) - Western theme
4. Blackjack Royal (CARD001) - Card game
5. Golden Roulette (ROUL001) - Roulette
6. Dragon's Luck (SLOT004) - Asian theme
7. Lucky Leprechaun (SLOT005) - Irish theme
8. Space Adventure (SLOT006) - Sci-fi theme
9. Video Poker Deluxe (CARD002) - Poker
10. Enchanted Forest (SLOT007) - Fantasy theme

Для первой игры уже создана SEO запись на английском языке. Workflow создаст SEO для остальных языков.

## ⚠️ Важные замечания

1. **OpenAI API Key**: Вам нужен действующий API ключ OpenAI
2. **Rate Limits**: Учитывайте лимиты OpenAI API (добавлена задержка 2 секунды)
3. **Costs**: Генерация SEO через OpenAI платная, следите за расходами
4. **Production**: Для продакшена измените пароли в `docker-compose.yml`
5. **Backup**: Регулярно делайте бэкапы базы данных

## 🎯 Что дальше?

1. Добавьте больше игр в таблицу `providers_games`
2. Настройте автоматический запуск workflow (cron)
3. Добавьте уведомления об ошибках
4. Создайте dashboard для мониторинга
5. Оптимизируйте промпты для OpenAI

## 💡 Troubleshooting

### MySQL не запускается
```bash
docker-compose logs mysql
# Проверьте порт 3306
lsof -i :3306
```

### n8n не может подключиться к MySQL
- Используйте hostname `mysql` вместо `localhost`
- Проверьте credentials

### OpenAI возвращает ошибки
- Проверьте API key
- Проверьте баланс аккаунта
- Увеличьте задержку между запросами

---

**Готово! 🎉** Теперь у вас работающая система автоматической генерации SEO контента для игр!