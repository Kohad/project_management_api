# Project Management API

## Description
Rails 8 API for managing projects and tasks with:
- Devise + JWT authentication
- Role-based authorization (admin, manager, employee)
- Projects → Tasks → Assignee associations
- Pagination and filtering
- N+1 query optimization

## Setup Instructions

1. Clone repository:
https://github.com/Kohad/project_management_api.git
cd project_management_api


2. Install gems:


3. Setup database:


4. Run server:


## API Endpoints

### Authentication

- **Login**: `POST /login`
``json
{
"user": { "email": "admin@test.com", "password": "password" }
}

Response includes JWT token.

Logout: DELETE /logout
Header: Authorization: Bearer <JWT_TOKEN>

Projects

List Projects: GET /projects
Authorization required. Returns projects with manager & tasks.

Tasks

List Tasks: GET /tasks
Optional query params: status, assignee_id, project_id, page, per

Create Task: POST /tasks

{
  "project_id": 1,
  "task": { "title": "New Task", "status": "pending", "assignee_id": 3 }
}

Only admins or project managers can create tasks.



Notes

Default users seeded: Admin, Manager, Employee

JWT token must be sent in Authorization header for all protected routes

Pagination: default 10 per page using kaminari
