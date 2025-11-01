#!/bin/bash

# Цвета для вывода
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${BLUE}==================================${NC}"
echo -e "${BLUE}  SEO Automation Setup Script${NC}"
echo -e "${BLUE}==================================${NC}\n"

# Проверка Docker
echo -e "${BLUE}Проверка Docker...${NC}"
if ! command -v docker &> /dev/null; then
    echo -e "${RED}Docker не установлен! Установите Docker и попробуйте снова.${NC}"
    exit 1
fi

if ! command -v docker-compose &> /dev/null; then
    echo -e "${RED}Docker Compose не установлен! Установите Docker Compose и попробуйте снова.${NC}"
    exit 1
fi

echo -e "${GREEN}✓ Docker установлен${NC}\n"

# Создание структуры проекта
echo -e "${BLUE}Создание папки проекта...${NC}"
mkdir -p seo-automation
cd seo-automation

# Проверка наличия файлов
echo -e "${BLUE}Проверка файлов...${NC}"

if [ ! -f "docker-compose.yml" ]; then
    echo -e "${RED}✗ Файл docker-compose.yml не найден!${NC}"
    echo -e "${BLUE}Создайте файл docker-compose.yml в текущей директории${NC}"
    exit 1
fi

if [ ! -f "init.sql" ]; then
    echo -e "${RED}✗ Файл init.sql не найден!${NC}"
    echo -e "${BLUE}Создайте файл init.sql в текущей директории${NC}"
    exit 1
fi

echo -e "${GREEN}✓ Все файлы на месте${NC}\n"

# Остановка существующих контейнеров
echo -e "${BLUE}Остановка старых контейнеров (если есть)...${NC}"
docker-compose down 2>/dev/null

# Запуск контейнеров
echo -e "${BLUE}Запуск контейнеров...${NC}"
docker-compose up -d

# Ожидание запуска MySQL
echo -e "${BLUE}Ожидание запуска MySQL...${NC}"
sleep 10

# Проверка статуса
echo -e "\n${BLUE}Статус контейнеров:${NC}"
docker-compose ps

# Проверка данных в БД
echo -e "\n${BLUE}Проверка данных в базе...${NC}"
sleep 5
GAME_COUNT=$(docker exec seo_mysql mysql -u n8n_user -pn8n_password123 -D games_db -se "SELECT COUNT(*) FROM providers_games;" 2>/dev/null)

if [ ! -z "$GAME_COUNT" ]; then
    echo -e "${GREEN}✓ База данных готова!${NC}"
    echo -e "${GREEN}✓ Создано игр: $GAME_COUNT${NC}"
else
    echo -e "${RED}✗ Ошибка при проверке базы данных${NC}"
fi

# Финальная информация
echo -e "\n${GREEN}==================================${NC}"
echo -e "${GREEN}  Установка завершена!${NC}"
echo -e "${GREEN}==================================${NC}\n"

echo -e "${BLUE}Доступы:${NC}"
echo -e "n8n: ${GREEN}http://localhost:5678${NC}"
echo -e "  Login: ${GREEN}admin${NC}"
echo -e "  Password: ${GREEN}admin123${NC}\n"

echo -e "${BLUE}MySQL Connection (для n8n):${NC}"
echo -e "  Host: ${GREEN}mysql${NC}"
echo -e "  Port: ${GREEN}3306${NC}"
echo -e "  Database: ${GREEN}games_db${NC}"
echo -e "  User: ${GREEN}n8n_user${NC}"
echo -e "  Password: ${GREEN}n8n_password123${NC}\n"

echo -e "${BLUE}MySQL Connection (внешнее):${NC}"
echo -e "  Host: ${GREEN}localhost${NC}"
echo -e "  Port: ${GREEN}3306${NC}"
echo -e "  Database: ${GREEN}games_db${NC}"
echo -e "  User: ${GREEN}n8n_user${NC}"
echo -e "  Password: ${GREEN}n8n_password123${NC}\n"

echo -e "${BLUE}Полезные команды:${NC}"
echo -e "  Просмотр логов: ${GREEN}docker-compose logs -f${NC}"
echo -e "  Остановка: ${GREEN}docker-compose stop${NC}"
echo -e "  Запуск: ${GREEN}docker-compose start${NC}"
echo -e "  Перезапуск: ${GREEN}docker-compose restart${NC}"
echo -e "  Удаление: ${GREEN}docker-compose down -v${NC}\n"

echo -e "${BLUE}Следующие шаги:${NC}"
echo -e "1. Откройте ${GREEN}http://localhost:5678${NC} в браузере"
echo -e "2. Войдите с credentials: ${GREEN}admin/admin123${NC}"
echo -e "3. Настройте MySQL и OpenAI credentials"
echo -e "4. Импортируйте n8n workflow"
echo -e "5. Запустите workflow!\n"