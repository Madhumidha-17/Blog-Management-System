# Blogify - Professional Java MVC Blog Management System

Blogify is a placement-level, production-ready Blog Management System web application designed with **MVC Architecture** using **Java Servlets**, **JSP (with JSTL)**, **JDBC**, and **MySQL**. It features a modern Minimal + Glassmorphic interface with advanced analytics, interactive comment replies, search filtering, and robust security setups.

## 🚀 Key Features

1. **MVC Architecture & Java Backend**:
   - **Models**: Business data objects (`User`, `Blog`, `Category`, `Comment`).
   - **Controllers**: Jakarta Servlet classes handling mapping routes, session management, registration, profile configuration, and blog publishing.
   - **Views**: Premium, typographically optimized JSP pages utilizing JSTL tags for template rendering.
   - **DAOs**: Data Access Objects communicating with MySQL using prepared SQL statements to prevent SQL Injection.
2. **Dual-Mode Data Fallback (Resilient)**:
   - If MySQL Server is not running or credentials are not yet configured, the system **automatically falls back to In-Memory session storage**. You can demonstration the full CRUD (Create, Read, Update, Delete) capability of the app immediately without any database configurations!
3. **Advanced Admin Dashboard (Dark Mode Theme)**:
   - Detailed analytics tracking total views, articles count, category distributions, and monthly blogs progress using custom pure-CSS charts.
   - Global categories control manager.
4. **Interactive Front-end**:
   - Beautiful theme switcher (Light/Dark mode) with local storage sync.
   - Full article search engine with category filter tabs.
   - Modern commenting systems with nested replies and liking indicators.
   - Security controls (password strength analyzer, visibility toggle).

---

## 📂 Project Directory Structure

```
Blog-Management-System/
├── pom.xml                  # Maven Project Dependencies
├── build.cmd                # Custom batch Maven compiler wrapper
├── schema.sql               # Database setup table definitions & seed inserts
├── Dockerfile               # Packaging for Tomcat deployments
└── src/
    └── main/
        ├── java/
        │   └── com/blog/
        │       ├── controller/   # Java Servlet Controllers (HTTP)
        │       ├── dao/          # Database Access Layer with fallback seeding
        │       ├── model/        # Entities / Data Models
        │       └── util/         # Database connection managers
        ├── resources/
        │   └── db.properties     # Database credentials
        └── webapp/
            ├── WEB-INF/
            │   └── web.xml       # Web application descriptor
            ├── assets/
            │   ├── css/          # Glassmorphic layout styling
            │   └── js/           # Toast, dark theme, and input validation
            └── *.jsp             # Dynamic JSP Views
```

---

## 🛠️ Installation & Setup (Local)

### Prerequisites
* **Java SDK 17 or higher** (Java 25 is fully supported)
* **Apache Tomcat 10.x** (Jakarta EE 10 servlet container)
* **MySQL Server** (Optional, falls back to in-memory mode if absent)

### 1. Database Setup
1. Open your MySQL client and run:
   ```sql
   CREATE DATABASE blog_db;
   ```
2. Import the `schema.sql` file into the database:
   ```bash
   mysql -u your_username -p blog_db < schema.sql
   ```
3. Update connection credentials in `src/main/resources/db.properties`:
   ```properties
   db.url=jdbc:mysql://localhost:3306/blog_db?useSSL=false&serverTimezone=UTC
   db.username=your_username
   db.password=your_password
   ```

### 2. Compilation & Build
The project comes with a custom Maven wrapper batch script (`build.cmd`), which downloads Maven locally and compiles the code without requiring global installations:
1. Open terminal inside the project root directory.
2. Build the project and package it as a `.war` file:
   ```bash
   .\build.cmd clean package
   ```
3. After compilation, you will find the package file at:
   `target/blog-management-system.war`

### 3. Running on Tomcat
1. Copy `target/blog-management-system.war` into the `webapps/` folder of your Apache Tomcat 10 installation.
2. Start the Tomcat Server.
3. Open your browser and navigate to:
   `http://localhost:8080/blog-management-system/`

---

## ☁️ Deployment (Cloud)

You can deploy this web application easily to **Render** or **Railway** for free using the included `Dockerfile` (which configures Tomcat 10 automatically):

1. Link your GitHub repository to [Render.com](https://render.com).
2. Create a new **Web Service**.
3. Under **Runtime**, select **Docker**.
4. Set the build to automatically deploy. Render will build from the Dockerfile, bundle your Servlets/JSP, and serve it live!
