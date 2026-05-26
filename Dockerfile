FROM python:3.14

WORKDIR /app

COPY requirements/backend.in requirements/backend.in

RUN pip install -r requirements/backend.in

COPY . .

CMD ["uvicorn", "spaceship.main:app", "--host=0.0.0.0", "--port=8080"]