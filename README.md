# 🩸 Blood Donor Management System

A Java-based desktop application developed to efficiently manage blood donor records, blood stock, and donor communication. This system simplifies donor management through CRUD operations, real-time blood stock tracking, email notifications, dashboard analytics, and report generation.

---

## 📌 Project Overview

The **Blood Donor Management System (BDMS)** is designed to help blood banks and organizations manage donor information efficiently. It enables administrators to maintain donor records, search donors by blood group and location, monitor blood stock, restore deleted records, and send important notifications to donors via email.

---

## ✨ Key Features

### 👤 Donor Management
- Add New Donor
- Update Donor Details
- View All Donors

### 🔍 Search Donors
- Search by Blood Group
- Search by Location

### 🩸 Blood Stock Management
- Increase Blood Stock
- Decrease Blood Stock
- View Blood Stock Details

### ♻️ Donor Recovery
- Delete Donor
- Restore Deleted Donor

### 📧 Email Notification System
- Registration Confirmation Email
- Blood Donation Camp Alert Email
- Blood Requirement Alert Email
- Email History
- Deleted Email History

### 📱 SMS Management
- SMS History
- Deleted SMS History

### 📊 Dashboard
- Total Donors
- Active Donors
- Deleted Donors
- Age-wise Donor Bar Chart
- Blood Stock Pie Chart

### 🔐 Authentication
- Secure Login
- Forgot Password
- OTP Verification
- Password Reset

---

## 🛠 Technologies Used

### Programming Language
- Java

### Java Technologies
- Core Java
- Advanced Java
- Java Swing
- JDBC
- Maven

### Frameworks
- Hibernate
- Spring Boot

### Database
- MySQL

### Testing
- Manual Testing
- Selenium with Python

### Other Tools
- Git
- GitHub
- NetBeans IDE
- MySQL Workbench

---

## 📂 Project Structure

```
BloodDonorManagementSystem
│
├── src/
├── database/
│   └── bdms.sql
├── screenshots/
├── lib/
├── README.md
├── pom.xml
└── .gitignore
```

---

## 📸 Screenshots

### Login Page
![Login](screenshots/login.png)

### Dashboard
![Dashboard](screenshots/dashboard.png)

### Add New Donor
![Add Donor](screenshots/add_donor.png)

### Search Donor
![Search](screenshots/search_blood.png)

### Blood Stock
![Stock](screenshots/stock_details.png)

### Email Alert
![Email](screenshots/mail_alert.png)

---

## 🗄 Database

The project includes the complete MySQL database.

```
database/
└── bdms.sql
```

Import **bdms.sql** using MySQL Workbench before running the application.

---

## 🚀 How to Run

1. Clone this repository.

```
git clone https://github.com/Vaishnavi2004-Tech/Blood-Donor-Management-System.git
```

2. Open the project in NetBeans.

3. Import the database:

```
database/bdms.sql
```

4. Update the MySQL username and password in `ConnectionProvider.java`.

5. Build the project using Maven.

6. Run the project.

---

## 📊 Modules

- Login
- Dashboard
- Add Donor
- Update Donor
- View Donors
- Search by Blood Group
- Search by Location
- Blood Stock Management
- Delete Donor
- Restore Donor
- Registration Email
- Camp Alert Email
- Blood Requirement Email
- Email History
- SMS History
- Forgot Password
- OTP Verification
- Password Reset

---

## 💡 Highlights

- Java Swing Desktop Application
- Complete CRUD Operations
- Email Notification System
- Dashboard Analytics
- Bar & Pie Charts
- Restore Deleted Donors
- Maven Project Structure
- MySQL Database Integration
- Secure Login System
- Password Recovery using OTP

---

## 👩‍💻 Author

**S. S. Vaishnavi**

- GitHub: https://github.com/Vaishnavi2004-Tech
- LinkedIn: https://www.linkedin.com/in/vaishnavi-subramaniyan/

---

⭐ If you found this project useful, consider giving it a Star!
