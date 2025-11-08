# Resume Builder Application

A full-stack Resume Builder application built with React (Frontend) and Java Spring Boot (Backend).

## Features

- Real-time resume preview as you type
- Dynamic work experience section with add/remove functionality
- Save resumes to database
- Print/PDF export functionality
- Responsive design that works on all devices

## Project Structure

```
resume-builder-react-java/
├── backend/                              # Java Spring Boot backend
│   ├── src/                              # Backend source code
│   │   └── main/
│   │       ├── java/com/resume/builder/  # Java classes
│   │       │   ├── controller/           # REST API controllers
│   │       │   ├── dto/                  # Data Transfer Objects
│   │       │   ├── model/                # JPA entities
│   │       │   ├── repository/           # Spring Data repositories
│   │       │   ├── service/              # Business logic services
│   │       │   └── ResumeBuilderApplication.java  # Main application class
│   │       └── resources/                # Application configuration
│   ├── pom.xml                           # Maven configuration
│   ├── run-backend.bat                   # Script to run backend
│   └── build-backend.bat                 # Script to build backend
├── frontend/                             # React frontend application
│   └── resume-builder/                   # Create React App project
├── start-app.bat                         # Script to start both frontend and backend
└── build-app.bat                         # Script to build both frontend and backend
```

## Prerequisites

- Java 17 or higher
- Node.js 14 or higher
- npm 6 or higher

## Running the Application

### Backend (Java Spring Boot)

1. Navigate to the backend directory:
   ```
   cd backend
   ```

2. Option 1 - If you have Maven installed:
   ```
   mvn spring-boot:run
   ```

3. Option 2 - If you don't have Maven installed:
   ```
   run-backend.bat
   ```

   The backend will start on port 8080.

### Frontend (React)

1. Open a new terminal and navigate to the frontend directory:
   ```
   cd frontend/resume-builder
   ```

2. Install dependencies:
   ```
   npm install
   ```

3. Start the React development server:
   ```
   npm start
   ```

   The frontend will start on port 3000.

## Usage

1. Open your browser and go to http://localhost:3000
2. Fill in your resume information in the form on the left
3. See the live preview update on the right
4. Click "Save Resume" to save to the database
5. Click "Print as PDF" to export your resume

## API Endpoints

- `GET /api/resumes` - Get all resumes
- `GET /api/resumes/{id}` - Get a specific resume
- `POST /api/resumes` - Create a new resume
- `PUT /api/resumes/{id}` - Update an existing resume
- `DELETE /api/resumes/{id}` - Delete a resume

## Database

The application uses an in-memory H2 database for development purposes. The database is reset each time the application restarts.

To access the H2 console:
1. Go to http://localhost:8080/h2-console
2. Use the following settings:
   - JDBC URL: jdbc:h2:mem:testdb
   - Username: sa
   - Password: password

## Technologies Used

### Backend
- Java 17
- Spring Boot 3.1
- Spring Data JPA
- H2 Database
- Maven

### Frontend
- React 18
- Axios for HTTP requests
- CSS3 with modern styling
- Responsive design

## Development

To build the project for production:

### Backend

Option 1 - With Maven:
```
mvn clean package
```

Option 2 - Without Maven:
```
cd backend
build-backend.bat
```

### Frontend
```
cd frontend/resume-builder
npm run build
```

## Quick Start

To quickly start both the frontend and backend:

```
start-app.bat
```

This will start both servers and display the URLs where you can access them.