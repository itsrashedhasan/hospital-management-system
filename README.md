# Hospital Management System

A web-based Hospital Management System built with **Python Flask**, **MySQL**, **SQLAlchemy**, **Flask-Login**, **HTML**, **CSS**, and **Bootstrap**.

The system is designed to simplify hospital appointment management, patient record handling, doctor information management, user authentication, and database activity monitoring through SQL triggers.

---

## Overview

Hospital Management System is a database-driven web application that helps manage essential hospital workflows through a simple and responsive interface.

The application allows users to register, log in, book appointments, manage patient booking records, add doctor information, and monitor patient record changes through database trigger logs. It is suitable as a lightweight healthcare management prototype for small clinics, hospitals, and database-focused web application demonstrations.

---

## Features

* User registration and login
* Role-based access for patients and doctors
* Patient appointment booking
* Doctor information management
* View appointment booking details
* Edit and delete patient booking records
* Search doctors by department
* SQL trigger-based patient activity logging
* Responsive web interface
* MySQL database integration
* Flask route-based page navigation
* SQLAlchemy ORM-based database operations

---

## Tech Stack

| Category         | Technology           |
| ---------------- | -------------------- |
| Backend          | Python Flask         |
| Database         | MySQL                |
| ORM              | SQLAlchemy           |
| Authentication   | Flask-Login          |
| Frontend         | HTML, CSS, Bootstrap |
| Database Tool    | phpMyAdmin / XAMPP   |
| Security Utility | Werkzeug Security    |
| Template Engine  | Jinja2               |

---

## Project Structure

```text
hospital-management-system/
│
├── README.md
├── LICENSE
├── .gitignore
├── requirements.txt
├── .env.example
├── main.py
│
├── templates/
│   ├── base.html
│   ├── index.html
│   ├── signup.html
│   ├── login.html
│   ├── patient.html
│   ├── doctor.html
│   ├── booking.html
│   ├── edit.html
│   └── trigers.html
│
├── static/
│   ├── css/
│   │   └── virtualregister.css
│   └── images/
│
└── database/
    └── hms.sql
```

---

## Core Modules

### Authentication

The system provides signup, login, logout, and session-based user access using Flask-Login.

### Patient Appointment Management

Patients can book appointments by providing details such as name, gender, slot, time, date, disease, department, and phone number.

### Doctor Management

Doctor information can be added with doctor name, email, and department.

### Booking Management

Users can view booking details. Patient records can be edited or deleted through the booking interface.

### Trigger Log Monitoring

The database includes trigger-based logging for patient record insert, update, and delete operations. This helps track changes in patient data and improves database transparency.

---

## Installation and Setup

### 1. Clone the Repository

```bash
git clone https://github.com/itsrashedhasan/hospital-management-system.git
cd hospital-management-system
```

### 2. Create a Virtual Environment

For Windows PowerShell:

```powershell
python -m venv venv
.\venv\Scripts\activate
```

For Linux/macOS:

```bash
python3 -m venv venv
source venv/bin/activate
```

### 3. Install Dependencies

```bash
pip install -r requirements.txt
```

### 4. Configure Environment Variables

Create a `.env` file based on `.env.example`.

```env
SECRET_KEY=your-secret-key
DATABASE_URL=mysql://root:@localhost/hmsdb
```

Update the database username, password, host, and database name according to your local MySQL setup.

### 5. Set Up the Database

Start XAMPP and make sure **Apache** and **MySQL** are running.

Open phpMyAdmin and create a database named:

```sql
hmsdb
```

Then import:

```text
database/hms.sql
```

### 6. Run the Application

```bash
python main.py
```

Open your browser and visit:

```text
http://127.0.0.1:5000/
```

---

## Main Routes

| Route           | Description                 |
| --------------- | --------------------------- |
| `/`             | Home page                   |
| `/signup`       | User registration           |
| `/login`        | User login                  |
| `/logout`       | User logout                 |
| `/patients`     | Patient appointment booking |
| `/doctors`      | Doctor information entry    |
| `/bookings`     | Appointment booking records |
| `/edit/<pid>`   | Edit patient booking        |
| `/delete/<pid>` | Delete patient booking      |
| `/details`      | Patient trigger log details |
| `/search`       | Search doctor by department |
| `/test`         | Database connection test    |

---

## Database Tables

The system uses the following main database tables:

* `user`
* `patients`
* `doctors`
* `trigr`
* `test`

The `trigr` table stores trigger logs for patient insert, update, and delete operations.

---

## Security Notes

This project is a learning-focused web application and should be improved before production use.

Recommended improvements:

* Store secret keys in environment variables
* Hash passwords before storing them
* Use stronger validation for form inputs
* Add CSRF protection
* Use role-based authorization more strictly
* Remove demo data before deployment
* Disable debug mode in production

---

## Limitations

* No dedicated admin dashboard
* No billing module
* No prescription management
* No mobile application
* No email notification system enabled
* Basic role management only
* Local MySQL setup required
* Not production-ready without further security improvements

---

## Future Improvements

* Add admin dashboard
* Add appointment approval workflow
* Add prescription management
* Add billing and payment module
* Add email/SMS appointment confirmation
* Add multi-factor authentication
* Add patient medical history module
* Add REST API support
* Add deployment configuration
* Add mobile-responsive improvements
* Add Docker support

---

## Author

**Rashedul Hasan Shohan**

---

## License

This project is licensed under the MIT License.
