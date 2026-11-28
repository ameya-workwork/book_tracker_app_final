

# 📚 Book Tracker

A personal book-tracking application built with **Flutter and FastAPI**, allowing users to maintain their own reading collection through a dedicated user interface and a custom REST API.

The application supports manually adding books, viewing saved entries, retrieving individual books, and deleting books from the collection.

## ✨ Features

- **Manual Book Entry:** Add books with details including title, author, personal quote, and rating.
- **Book Collection:** Retrieve and display the collection of saved books.
- **Individual Book Retrieval:** Fetch book details using a unique book ID.
- **Delete Books:** Remove books from the collection.
- **Custom REST API:** Backend developed independently using FastAPI.
- **Interactive API Documentation:** Explore and test API endpoints through automatically generated Swagger UI.

## 🛠️ Tech Stack

| Component | Technology |
|---|---|
| Frontend | Flutter |
| Programming Language | Dart |
| Backend | Python |
| Backend Framework | FastAPI |
| API Testing | Swagger UI / OpenAPI |
| Data Persistence | File-based JSON storage |

## 🔌 API Endpoints

All book-related endpoints use the `/books` prefix.

| Method | Endpoint | Description |
|---|---|---|
| GET | `/books/get` | Retrieve all books |
| POST | `/books/create` | Add a new book |
| GET | `/books/{book_id}` | Retrieve a specific book |
| DELETE | `/books/delete/{book_id}` | Delete a book |

### Book Data Structure

Each book contains:

- `id`: Unique identifier generated using UUID
- `title`: Book title
- `writer`: Author's name
- `quote`: A memorable quote from the book
- `rating`: User-assigned book rating

## 📖 API Documentation

FastAPI automatically generates interactive API documentation.

After starting the backend, access:

`http://127.0.0.1:8000/docs`

The Swagger UI allows you to test endpoints, submit requests, and inspect API responses directly.

## ⚙️ Implementation Highlights

- Designed custom request and response schemas using Pydantic.
- Implemented RESTful endpoints for book creation, retrieval, and deletion.
- Generated unique book identifiers using Python's UUID module.
- Used separate storage and schema modules to organize backend functionality.
- Implemented file-based persistence to retain book entries between application runs.
- Connected the Flutter frontend to the custom backend API.

## 🚀 Future Improvements

- Database integration for scalable data persistence.
- Enhanced book categorization and reading progress tracking.
- Additional search and filtering functionality.

## 👩‍💻 About

A personal project exploring cross-platform application development, backend engineering, REST API design, and frontend-backend integration.
