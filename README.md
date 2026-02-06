# Проектировщик задач с канбан доской

Веб-приложение для управления задачами с канбан доской и базой данных SQLite.

## Возможности

- ✅ Создание, редактирование и удаление задач
- 📋 Канбан доска с колонками: К выполнению, В работе, Выполнено
- 🎯 Приоритеты задач (низкий, средний, высокий)
- 💾 Сохранение в базе данных SQLite
- 🔄 Drag-and-drop для перемещения задач между колонками

## Установка

### Backend

```bash
npm install
```

### Frontend

```bash
cd client
npm install
```

## Запуск

### Режим разработки

В одном терминале:
```bash
npm run dev
```

В другом терминале:
```bash
npm run client
```

### Production

```bash
npm run build
npm start
```

## Технологии

- **Backend**: Node.js, Express, SQLite3
- **Frontend**: React, HTML5 Drag and Drop API
- **Стили**: CSS3

## API Endpoints

- `GET /api/tasks` - Получить все задачи
- `GET /api/tasks/:id` - Получить задачу по ID
- `POST /api/tasks` - Создать новую задачу
- `PUT /api/tasks/:id` - Обновить задачу
- `DELETE /api/tasks/:id` - Удалить задачу
- `PATCH /api/tasks/:id/status` - Обновить статус задачи

