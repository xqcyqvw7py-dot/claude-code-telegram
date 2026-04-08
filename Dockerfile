FROM python:3.11-slim

WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y \
    git \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Install Poetry
RUN pip install poetry

# Copy pyproject.toml and poetry.lock
COPY pyproject.toml poetry.lock* ./

# Install Python dependencies (with voice extras for Mistral/OpenAI support)
RUN poetry config virtualenvs.create false && \
    poetry install --no-interaction --no-ansi --extras voice

# Copy application code
COPY . .

# Create data directory for SQLite
RUN mkdir -p /app/data

# Run the bot
CMD ["poetry", "run", "python", "-m", "src.main"]
