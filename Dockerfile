# Use the official lightweight Python image
FROM python:3.9.25-slim

LABEL authors="bbhatia"

# Set working directory inside the container
#It creates a folder called /app inside the container (if it doesn’t already exist).
#Then it switches to that directory, so every subsequent command (like COPY, RUN, or CMD) runs inside /app
WORKDIR /app

# Copy all project files into the container
COPY . .

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Expose port 5000 for Flask
EXPOSE 5000

#| Line                         | Purpose                                                          |
#| ---------------------------- | ---------------------------------------------------------------- |
#| `ENV FLASK_APP=main.py`      | Tells Flask which file to use as the main app                    |
#| `ENV FLASK_RUN_HOST=0.0.0.0` | Makes Flask accessible from outside the container (your browser) |
# Environment variables
ENV FLASK_APP=main.py
ENV FLASK_RUN_HOST=0.0.0.0

# Run the Flask app
#CMD defines the default command that will execute when the container starts (unless you override it).
#["flask", "run"] runs Flask’s built-in development server inside the container.
CMD ["flask", "run"]
