# CareAssist – Medical Billing and Claims Management System

CareAssist is a full-stack Medical Billing and Claims Management System developed using Spring Boot, React, and MySQL. The application streamlines healthcare billing by connecting patients, healthcare providers, insurance companies, and administrators on a single platform.

The system enables patients to enroll in insurance plans, view invoices, and submit insurance claims. Healthcare providers can generate medical invoices, insurance companies can review and process claims, and administrators can monitor the overall system through a centralized dashboard.

The project follows a layered architecture using Spring Boot REST APIs with JWT-based authentication and a responsive React frontend. The backend uses MySQL for persistent data storage, while the application is deployed on AWS EC2 with Nginx serving the frontend.

---

## Table of Contents

- [Project Objectives](#project-objectives)
- [Features](#features)
- [Tech Stack](#tech-stack)
- [System Architecture](#system-architecture)
- [User Roles](#user-roles)
- [Project Modules](#project-modules)
- [Project Structure](#project-structure)
- [Installation & Setup Guide](#installation--setup-guide)
- [API Endpoints](#api-endpoints)
- [Application Screenshots](#application-screenshots)
- [Future Enhancements](#future-enhancements)
- [Author](#author)
- [License](#license)

## Project Objectives

- Simplify medical billing and insurance claim processing.
- Provide secure role-based authentication using JWT.
- Enable healthcare providers to generate patient invoices.
- Allow patients to enroll in insurance plans and submit claims.
- Allow insurance companies to approve or reject claims.
- Provide administrators with complete visibility of users, claims, and payments.
- Reduce manual paperwork through digital claim management.

## Project Status

**Status:** ✅ Completed

This project has been successfully developed, tested, and deployed on AWS EC2.

## Features

### Authentication
- User Registration
- Secure Login with JWT Authentication
- Role-Based Authorization
- Forgot Password
- Reset Password via Email
- Automatic Logout on Token Expiration

### Patient Module
- View Available Insurance Plans
- Enroll in Insurance Plans
- View Enrolled Insurance
- View Medical Invoices
- Submit Insurance Claims
- View Claim History

### Healthcare Provider Module
- Provider Dashboard
- Generate Patient Invoices
- View Generated Invoices

### Insurance Company Module
- Insurance Dashboard
- Review Submitted Claims
- Approve Claims
- Reject Claims
- View Processed Claims

### Administrator Module
- Admin Dashboard
- View Registered Users
- View Insurance Claims
- View Payment Details

### Security
- JWT Authentication & Authorization
- Password Encryption using BCrypt
- Protected REST APIs
- Role-Based Access Control (RBAC)

### Additional Features
- Responsive User Interface
- Form Validation
- Global Exception Handling
- Email Notifications
- Logging
- Swagger API Documentation
- AWS EC2 Deployment
- Nginx Configuration

## Tech Stack

### Frontend
- React.js
- Vite
- JavaScript (ES6+)
- React Router DOM
- Axios
- Bootstrap 5
- Formik
- Yup

### Backend
- Java 21
- Spring Boot 3.5
- Spring Security
- Spring Data JPA
- Hibernate
- RESTful APIs
- JWT Authentication

### Database
- MySQL

### Build & Dependency Management
- Maven

### API Testing
- Postman
- Swagger (OpenAPI)

### Development Tools
- Spring Tool Suite (STS)
- Visual Studio Code
- MySQL Workbench
- Git
- GitHub

### Deployment
- AWS EC2
- Amazon S3
- Nginx
- Linux (Amazon Linux)

## System Architecture

```text
                    +---------------------------+
                    |        React Frontend     |
                    |      (Vite + Bootstrap)   |
                    +-------------+-------------+
                                  |
                                  | HTTP/HTTPS (REST APIs)
                                  |
                    +-------------v-------------+
                    |    Spring Boot Backend    |
                    |     (REST API + JWT)      |
                    +-------------+-------------+
                                  |
                    +-------------v-------------+
                    |        MySQL Database     |
                    +---------------------------+

Additional Services
-------------------
• JWT Authentication & Authorization
• Email Notification Service
• Swagger API Documentation
• AWS EC2 Deployment
• Nginx Reverse Proxy
• Amazon S3 (Frontend Static Files)
```

## User Roles

### Patient
Patients can perform the following actions:

- Register and log in securely.
- View available insurance plans.
- Enroll in an insurance plan.
- View enrolled insurance details.
- View medical invoices.
- Submit insurance claims with supporting documents.
- Track claim status and claim history.
- Reset password using email verification.

---

### Healthcare Provider

Healthcare providers can:

- Log in securely.
- Generate medical invoices for patients.
- View generated invoices.
- Manage patient billing information.

---

### Insurance Company

Insurance companies can:

- Log in securely.
- Review submitted insurance claims.
- Approve or reject claims.
- View processed claims.
- Manage claim processing workflow.

---

### Administrator

Administrators can:

- Log in securely.
- View all registered users.
- Monitor insurance claims.
- View payment information.
- Access the system dashboard.

## Project Modules

### Authentication Module
- User Registration
- User Login
- JWT Authentication
- Role-Based Authorization
- Forgot Password
- Reset Password
- Secure Logout

---

### Patient Module
- Patient Dashboard
- View Insurance Plans
- Enroll in Insurance Plans
- View My Insurance
- View Medical Invoices
- Submit Insurance Claims
- View Claim History

---

### Healthcare Provider Module
- Provider Dashboard
- Generate Medical Invoices
- View Generated Invoices

---

### Insurance Company Module
- Insurance Dashboard
- Review Pending Claims
- Approve Claims
- Reject Claims
- View Processed Claims

---

### Administrator Module
- Admin Dashboard
- View Registered Users
- View Insurance Claims
- View Payment Details

---

### Backend Modules
- RESTful APIs
- Service Layer
- Repository Layer
- DTO Layer
- Entity Layer
- Exception Handling
- JWT Security
- Email Notification
- Logging
- Swagger Documentation

---

### Database Modules
- User Management
- Patient Management
- Provider Management
- Insurance Management
- Invoice Management
- Claims Management
- Payment Management
- Notification Management

## Project Structure

```text
CareAssist/
│
├── README.md
│
├── CareAssist-Backend/
│   ├── src/
│   │   ├── main/
│   │   │   ├── java/
│   │   │   └── resources/
│   │   └── test/
│   ├── pom.xml
│   └── ...
│
├── CareAssist-Frontend/
│   ├── public/
│   ├── src/
│   │   ├── components/
│   │   ├── pages/
│   │   ├── routes/
│   │   ├── services/
│   │   ├── assets/
│   │   └── App.jsx
│   ├── package.json
│   └── ...
│
├── database/
│   └── careassist.sql
│
└── screenshots/
    ├── login.png
    ├── patient-dashboard.png
    ├── insurance-plans.png
    ├── submit-claim.png
    ├── admin-dashboard.png
    └── ...
```

## Installation & Setup Guide

### Prerequisites

Make sure the following software is installed:

- Java 21
- Maven
- Node.js (v18 or later)
- MySQL 8.x
- Git
- Spring Tool Suite (STS) or IntelliJ IDEA
- Visual Studio Code

---

## Backend Setup

1. Clone the repository.

2. Navigate to the backend project.

```bash
cd CareAssist-Backend
```

3. Configure the MySQL database in `application.properties`.

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/careassist
spring.datasource.username=YOUR_USERNAME
spring.datasource.password=YOUR_PASSWORD
```

4. Build the project.

```bash
mvn clean install
```

5. Run the Spring Boot application.

```bash
mvn spring-boot:run
```

The backend will start at:

```
http://localhost:8080
```

---

## Database Setup

1. Open MySQL Workbench.

2. Create a database named:

```sql
careassist
```

3. Execute the SQL script located in:

```
database/careassist.sql
```

---

## Frontend Setup

1. Navigate to the frontend project.

```bash
cd CareAssist-Frontend
```

2. Install dependencies.

```bash
npm install
```

3. Start the development server.

```bash
npm run dev
```

The frontend will be available at:

```
http://localhost:5173
```

---

## Default Workflow

1. Start MySQL Server.
2. Run the Spring Boot Backend.
3. Start the React Frontend.
4. Open your browser.
5. Access the application at:

```
http://localhost:5173
```

## API Endpoints

### Authentication

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/auth/login` | User Login |
| POST | `/auth/register` | User Registration |
| POST | `/auth/forgot-password` | Send Password Reset Email |
| POST | `/auth/reset-password` | Reset User Password |

---

### Patient APIs

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/patients/{id}` | Get Patient Details |
| GET | `/api/patients/email/{email}` | Get Patient by Email |
| GET | `/api/plans` | View Insurance Plans |
| POST | `/api/enrollments` | Enroll Insurance Plan |
| GET | `/api/enrollments/patient/{patientId}` | View My Insurance |
| GET | `/api/invoices/patient/{patientId}` | View Patient Invoices |
| POST | `/api/claims` | Submit Insurance Claim |
| GET | `/api/claims/patient/{patientId}` | View Claim History |

---

### Healthcare Provider APIs

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/api/invoices` | Generate Invoice |
| GET | `/api/invoices/provider/{providerId}` | View Generated Invoices |

---

### Insurance Company APIs

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/claims/pending` | View Pending Claims |
| PUT | `/api/claims/{claimId}/approve` | Approve Claim |
| PUT | `/api/claims/{claimId}/reject` | Reject Claim |
| GET | `/api/claims/processed` | View Processed Claims |

---

### Administrator APIs

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/admin/users` | View All Users |
| GET | `/api/admin/claims` | View All Claims |
| GET | `/api/admin/payments` | View All Payments |

## Application Screenshots

### Login Page

![Login](screenshots/login.png)

---

### Patient Dashboard

![Patient Dashboard](screenshots/patient-dashboard.png)

---

### Insurance Plans

![Insurance Plans](screenshots/insurance-plans.png)

---

### Submit Claim

![Submit Claim](screenshots/submit-claim.png)

---

### Claim History

![Claim History](screenshots/claim-history.png)

---

### Provider Dashboard

![Provider Dashboard](screenshots/provider-dashboard.png)

---

### Insurance Dashboard

![Insurance Dashboard](screenshots/insurance-dashboard.png)

---

### Admin Dashboard

![Admin Dashboard](screenshots/admin-dashboard.png)

---

### Swagger API Documentation

![Swagger](screenshots/swagger.png)

## Future Enhancements

The following enhancements can be implemented in future versions of CareAssist:

- Docker containerization for frontend and backend.
- CI/CD pipeline using GitHub Actions or Jenkins.
- OAuth 2.0 Authentication.
- AWS RDS integration.
- SMS and Email notifications.
- Online payment gateway integration.
- Patient profile management.
- Provider profile management.
- Insurance company profile management.
- Dashboard analytics and reports.
- File upload to Amazon S3.
- SonarQube code quality analysis.
- Microservices architecture.

## Author

**Name:** Dineshkumar S

**Course:** Bachelor of Engineering (Computer Science and Engineering)

**Project:** CareAssist – Medical Billing and Claims Management System

**Technologies:** Spring Boot, React, MySQL, JWT, AWS

## License

This project was developed for educational and learning purposes as part of a Full Stack Java Development case study.

It is intended for academic demonstration and portfolio purposes only.