# Use an official Python image
FROM python:3.9-slim

# Set the working directory inside the container
WORKDIR /data

# Install Django (and any other dependencies)
RUN pip install --no-cache-dir django==3.2

# Copy the rest of the project files into the container
COPY . .

# Expose port 8000 for Django
EXPOSE 8000

# Default command to run the Django app
CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]

