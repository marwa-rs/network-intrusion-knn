# 1. Image Python officielle
FROM python:3.11-slim

# 2. Définit le dossier de travail
WORKDIR /app

# 3. Copier les fichiers du projet
COPY . /app

# 4. Installer les dépendances
RUN pip install --no-cache-dir -r requirements.txt

# 5. Exposer le port de FastAPI
EXPOSE 8000

# 6. Lancer l'API avec Uvicorn
CMD ["uvicorn", "src.api:app", "--host", "0.0.0.0", "--port", "8000"]
