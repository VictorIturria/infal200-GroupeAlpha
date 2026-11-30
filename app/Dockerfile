
FROM python:3.12-slim

# Répertoire de travail
WORKDIR /app

# Variables Python
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Copier les fichiers nécessaires à l'installation
COPY pyproject.toml README.md ./
COPY src/ ./src/

# Installer l'application et ses dépendances
RUN pip install --no-cache-dir .

# Créer un utilisateur non privilégié
RUN useradd --system --uid 10001 --create-home app \
    && mkdir -p /app/storage \
    && chown -R app:app /app

USER app

# Port de l'application
EXPOSE 8000

# Démarrage
CMD ["logisud"]

#bonjour