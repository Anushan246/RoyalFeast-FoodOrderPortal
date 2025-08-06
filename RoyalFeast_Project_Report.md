# RoyalFeast Web Application


## 1. Project Overview

**RoyalFeast** is a modern web application for restaurant ordering and user management, built using the Jakarta EE (Servlet/JSP) stack and styled with modern CSS.  
It supports user registration, login, order management, and profile features.

---

## 2. How to Run

### Prerequisites
- **Java JDK 24** (or compatible)
- **Apache Tomcat 10.1.x** (Jakarta EE 10+ compatible)
- **MySQL** (for database)
- **Eclipse IDE** (recommended for development)

### Steps

1. **Clone the Repository**
   ```sh
   git clone https://github.com/yourusername/royalfeast.git
   cd royalfeast
   ```

2. **Database Setup**
   - Create a MySQL database (e.g., `royalfeast`).
   - Import the provided SQL schema from the `sql/` directory.

3. **Configure Database Connection**
   - Update DB credentials in your DAO or config files if needed.

4. **Build and Deploy**
   - Open the project in Eclipse as a Dynamic Web Project.
   - Ensure the following JARs are in `src/main/webapp/WEB-INF/lib/`:
     - `jakarta.servlet-api-6.0.0.jar`
     - `mysql-connector-j-9.2.0.jar`
   - Right-click project → Run on Server → Choose Tomcat 10.1.x

5. **Access the App**
   - Open your browser and go to:  
     `http://localhost:8080/RoyalFest/`

---

## 3. Tools & Technologies Used

- **Backend:**  
  - Jakarta Servlet API (jakarta.servlet.*)
  - JSP (JavaServer Pages)
  - MySQL (JDBC)
- **Frontend:**  
  - HTML5, CSS3 (custom, responsive)
  - FontAwesome (icons)
- **Build/IDE:**  
  - Eclipse IDE for Enterprise Java
  - Apache Tomcat 10.1.x
- **Other:**  
  - Git & GitHub for version control

---

## 4. Key Features

- User Registration & Login
- Order Placement & Management
- Profile Management
- Responsive, modern UI
- Secure password handling (hashing recommended for production)

---

## 5. Notes

- Make sure your Tomcat server is running with Java 24+ and supports Jakarta EE 10+.
- If you encounter `ClassNotFoundException: HttpServletRequest`, ensure your servlet JAR is in the build path and not deployed with the WAR.
- For any issues, check the logs in `Tomcat/logs/` and the Eclipse console.

---

**For more details, see the code and comments in the repository.**