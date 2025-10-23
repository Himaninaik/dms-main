# JWT Authentication Setup

This document describes the JWT authentication implementation for the Document Management System (DMS).

## Overview

The system now includes complete JWT-based authentication with the following components:

### Backend Services

1. **Auth Service** (`auth-service`)
   - Handles user registration and login
   - Generates JWT tokens
   - Port: 8083
   - Endpoints:
     - `POST /api/auth/register` - Register new user
     - `POST /api/auth/login` - Login user and get JWT token

2. **Document Metadata Service** (`document-metadata-service`)
   - Protected by JWT authentication
   - All endpoints require valid JWT token
   - Port: 8081

3. **File Storage Service** (`filestorage-service`)
   - Protected by JWT authentication
   - All endpoints require valid JWT token
   - Port: 8082

4. **Gateway Service** (`gateway-service`)
   - Routes authentication requests to auth-service
   - Port: 8080

### Frontend Components

1. **Auth Service** (`src/app/services/auth.service.ts`)
   - Manages JWT token storage and validation
   - Handles login/logout functionality
   - Provides authentication headers for API calls

2. **Login Component** (`src/app/components/login/`)
   - User login form with validation
   - Redirects to documents page on successful login

3. **Register Component** (`src/app/components/register/`)
   - User registration form with validation
   - Redirects to login page after successful registration

4. **Navbar Component** (`src/app/components/navbar/`)
   - Shows login/logout options based on authentication status
   - Displays current user information

5. **Auth Guard** (`src/app/guards/auth.guard.ts`)
   - Protects routes that require authentication
   - Redirects unauthenticated users to login page

## Authentication Flow

1. **Registration**:
   - User fills registration form
   - Frontend sends POST request to `/api/auth/register`
   - Backend creates user with hashed password
   - User is redirected to login page

2. **Login**:
   - User fills login form
   - Frontend sends POST request to `/api/auth/login`
   - Backend validates credentials and returns JWT token
   - Frontend stores token in localStorage
   - User is redirected to documents page

3. **Protected API Calls**:
   - All API calls to protected services include JWT token in Authorization header
   - Format: `Authorization: Bearer <jwt_token>`
   - Backend services validate token before processing requests

4. **Logout**:
   - Frontend removes token from localStorage
   - User is redirected to login page

## JWT Configuration

- **Secret Key**: `MySuperSecretKeyForJWTGeneration12345`
- **Expiration**: 24 hours (86400000 ms)
- **Algorithm**: HS256

## Security Features

1. **Password Hashing**: BCrypt is used to hash passwords
2. **Token Validation**: All protected endpoints validate JWT tokens
3. **Route Protection**: Frontend routes are protected by auth guards
4. **Automatic Token Refresh**: Frontend checks token validity before API calls

## Running the System

1. Start all backend services:
   ```bash
   # Start discovery service first
   cd dms-system/discovery-service
   ./mvnw spring-boot:run

   # Start other services
   cd ../auth-service
   ./mvnw spring-boot:run

   cd ../gateway-service
   ./mvnw spring-boot:run

   cd ../document-metadata-service
   ./mvnw spring-boot:run

   cd ../filestorage-service
   ./mvnw spring-boot:run
   ```

2. Start frontend:
   ```bash
   cd dms-frontend
   npm install
   npm start
   ```

3. Access the application at `http://localhost:4200`

## Testing Authentication

1. Navigate to `http://localhost:4200`
2. You should be redirected to the login page
3. Register a new user or login with existing credentials
4. After successful login, you'll be redirected to the documents page
5. Try accessing protected routes without authentication - you should be redirected to login

## API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user

### Protected Endpoints (require JWT token)
- `GET /api/metadata` - List documents
- `POST /api/metadata` - Create document metadata
- `GET /api/metadata/{id}` - Get document metadata
- `PUT /api/metadata/{id}` - Update document metadata
- `DELETE /api/metadata/{id}` - Delete document metadata
- `POST /api/files/upload-chunk` - Upload file chunk
- `POST /api/files/finalize-upload/{chunkId}/{metadataId}` - Finalize upload
- `GET /api/files/download-chunk/{fileName}` - Download file chunk

## Troubleshooting

1. **CORS Issues**: Make sure the gateway service is running and properly configured
2. **Token Expired**: User will be redirected to login page automatically
3. **Service Discovery**: Ensure Eureka discovery service is running first
4. **Database**: Make sure MySQL is running and accessible with the configured credentials
