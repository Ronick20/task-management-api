# Task Management REST API

A simple task management REST API built with **FastAPI**, **SQLAlchemy**, and **SQLite**.

---

## Features

- **Create** a task
- **Get all** tasks
- **Get** a single task by ID
- **Update** task status (`pending` → `in_progress` → `done`)
- **Delete** a task
- Input validation via Pydantic v2
- Auto-generated interactive docs at `/docs`

---

## Tech Stack

| Layer    | Technology                  |
|----------|-----------------------------|
| Framework | FastAPI                    |
| ORM      | SQLAlchemy 2.x              |
| Database | SQLite (file: `tasks.db`)   |
| Validation | Pydantic v2               |
| Server   | Uvicorn                     |

---

## Project Structure

```
task-api/
├── app/
│   ├── __init__.py
│   ├── main.py        # FastAPI app & route definitions
│   ├── database.py    # DB engine & session setup
│   ├── models.py      # SQLAlchemy ORM models
│   ├── schemas.py     # Pydantic schemas (input validation)
│   └── crud.py        # Database operations
├── postman/
│   └── task_api_collection.json
├── schema.sql         # Database schema (reference)
├── requirements.txt
└── README.md
```

---

## Setup & Run

### 1. Clone the repository

```bash
git clone <your-repo-url>
cd task-api
```

### 2. Create and activate a virtual environment

```bash
python -m venv venv

# On macOS/Linux:
source venv/bin/activate

# On Windows:
venv\Scripts\activate
```

### 3. Install dependencies

```bash
pip install -r requirements.txt
```

### 4. Start the server

```bash
uvicorn app.main:app --reload
```

The API will be available at `http://127.0.0.1:8000`.

> The `tasks.db` SQLite file is created automatically on first run.

---

## API Reference

### Base URL
```
http://127.0.0.1:8000
```

### Endpoints

| Method   | Endpoint               | Description              |
|----------|------------------------|--------------------------|
| `GET`    | `/`                    | Health check             |
| `POST`   | `/tasks`               | Create a task            |
| `GET`    | `/tasks`               | Get all tasks            |
| `GET`    | `/tasks/{id}`          | Get a task by ID         |
| `PATCH`  | `/tasks/{id}/status`   | Update task status       |
| `DELETE` | `/tasks/{id}`          | Delete a task            |

---

### Task Fields

| Field         | Type     | Description                              |
|---------------|----------|------------------------------------------|
| `id`          | integer  | Auto-generated primary key               |
| `title`       | string   | Required. Max 200 characters.            |
| `description` | string   | Optional. Max 1000 characters.           |
| `status`      | enum     | `pending` \| `in_progress` \| `done`     |
| `created_at`  | datetime | Set automatically on creation            |

---

## cURL Examples

### Create a task
```bash
curl -X POST http://127.0.0.1:8000/tasks \
  -H "Content-Type: application/json" \
  -d '{"title": "Buy groceries", "description": "Milk, eggs, bread"}'
```

### Get all tasks
```bash
curl http://127.0.0.1:8000/tasks
```

### Get task by ID
```bash
curl http://127.0.0.1:8000/tasks/1
```

### Update task status
```bash
curl -X PATCH http://127.0.0.1:8000/tasks/1/status \
  -H "Content-Type: application/json" \
  -d '{"status": "in_progress"}'
```

### Delete a task
```bash
curl -X DELETE http://127.0.0.1:8000/tasks/1
```

---

## Interactive Docs

FastAPI provides auto-generated documentation:

- **Swagger UI**: [http://127.0.0.1:8000/docs](http://127.0.0.1:8000/docs)
- **ReDoc**: [http://127.0.0.1:8000/redoc](http://127.0.0.1:8000/redoc)

---

## Input Validation Rules

| Field         | Rule                                      |
|---------------|-------------------------------------------|
| `title`       | Required, non-blank, max 200 chars        |
| `description` | Optional, max 1000 chars                  |
| `status`      | Must be one of: `pending`, `in_progress`, `done` |

Validation errors return `422 Unprocessable Entity` with a detailed message.

---

## Error Responses

| Status | Meaning                        |
|--------|--------------------------------|
| `201`  | Task created successfully      |
| `204`  | Task deleted successfully      |
| `404`  | Task not found                 |
| `422`  | Validation error (bad input)   |
