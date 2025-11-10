# Use an official Python base image
FROM python:3.12-slim

# Set working directory inside container
WORKDIR /app

# Copy dependency list and install
COPY requirements.txt .
RUN pip install -r requirements.txt

# Copy the application code
COPY . .

# Expose Flask’s default port
EXPOSE 5000

# Command to run the app
CMD ["python", "app.py"]
