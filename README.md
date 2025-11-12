
# Telegram Circle Video Bot

Бот, который принимает обычные видео и возвращает их в формате телеграм-кружочков (video note).

## Функции

- Принимает обычное видео (`Message.video`)
- Проверяет длительность (по умолчанию до 90 секунд)
- Конвертирует в квадратное 720x720 видео через `ffmpeg`
- Отправляет как `video_note` (кружочек)
- Логи, обработка ошибок, автоудаление временных файлов

## Переменные окружения

- `BOT_TOKEN` — токен бота от BotFather (**обязателен**)
- `VIDEO_MAX_DURATION` — максимальная длительность ролика в секундах (необязательно, по умолчанию 90)
- `FFMPEG_BIN` — путь до бинарника ffmpeg (необязательно, по умолчанию `ffmpeg`)

## Запуск локально

```bash
python -m venv venv
source venv/bin/activate  # Windows: venv\Scripts\activate
pip install -r requirements.txt

export BOT_TOKEN=123456:ABC-DEF...  # Windows: set BOT_TOKEN=...
python bot.py
```

## Деплой на Render

1. Залей этот проект в GitHub.
2. На Render создай **Web Service** с:
   - Build Command: `pip install -r requirements.txt`
   - Start Command: `bash start.sh`
3. В разделе Environment → Env Vars добавь:
   - `BOT_TOKEN` со значением токена бота
4. Дождись деплоя — бот будет онлайн.

Хелсчек-команда в Телеграм: `/health`
