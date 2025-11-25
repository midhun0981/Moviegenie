# Use official Python base image
FROM python:3.12-slim

# Set working directory inside container
WORKDIR /app

# Install dependencies first (good for caching)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy everything into container
COPY . .

# Expose port 5000 for Flask
EXPOSE 5000

# Run the app using Gunicorn (production server)
CMD ["gunicorn", "-b", "0.0.0.0:5000", "app:app"]
