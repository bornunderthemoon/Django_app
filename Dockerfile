FROM python:3.11

WORKDIR /app

# Устанавливаем pip и Poetry
RUN pip install --upgrade pip && pip install poetry==2.2.1

# Настраиваем Poetry, чтобы он не создавал виртуальные окружения
RUN poetry config virtualenvs.create false

# Копируем файлы pyproject.toml и poetry.lock
COPY pyproject.toml poetry.lock ./

# Устанавливаем зависимости
RUN poetry install --no-root

# Копируем код приложения
COPY mysite ./

# Запускаем приложение с использованием Gunicorn
CMD ["gunicorn", "mysite.wsgi:application", "--bind", "0.0.0.0:8000"]
