
# 1. Use Python base image
FROM python:3.12-slim

# 2. Set working directory inside container
WORKDIR /app

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# 3. Copy requirements file
COPY requirements.txt .

# 4. Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# 5. Copy the complete project into container
COPY . .

# 6. Expose application port (if your app uses port 5000)
EXPOSE 5000

# 7. Start the Python application
CMD ["python", "app.py"]

