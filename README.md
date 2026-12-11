# ClaimSaathi AI – Smart Insurance Claim Assistant

A Java 21 + HTML + CSS + MySQL web application. It uses Java's built-in `HttpServer` and JDBC.

## Technology
- Java 21 (no Spring Boot)
- HTML and CSS only (no JavaScript or React)
- MySQL 8+ and MySQL Connector/J
- No Maven and no Apache Tomcat

## Features
- User registration and login
- Passwords hashed with PBKDF2-HMAC-SHA256
- User dashboard showing submitted claims and their statuses
- Claim submission
- Admin dashboard to review all claims, change status and add remarks
- Statuses: SUBMITTED, UNDER_REVIEW, APPROVED, REJECTED

## 1. Create the database
1. Open MySQL Workbench.
2. Open `database.sql` and execute it.
3. Register a normal account from the website.
4. To make that account an admin, run this SQL (replace the email):
   `UPDATE users SET role='ADMIN' WHERE email='admin@example.com';`
5. Log out and log back in. The admin dashboard will open automatically.

## 2. Add MySQL JDBC driver
Download MySQL Connector/J from https://dev.mysql.com/downloads/connector/j/ .
Choose the Platform Independent ZIP, extract it, and copy the `mysql-connector-j-<version>.jar` file into this project's `lib` folder.

## 3. Configure MySQL password
Open `run.bat` and replace `YOUR_MYSQL_PASSWORD` with your MySQL root password.
You can alternatively set `CLAIMSAATHI_DB_URL`, `CLAIMSAATHI_DB_USER`, and `CLAIMSAATHI_DB_PASSWORD` environment variables.

## 4. Run on Windows
1. Install Java 21 and make sure `java -version` and `javac -version` work in Command Prompt/PowerShell.
2. Make sure the Connector/J JAR is inside `lib`.
3. Double-click `run.bat`, or run it from PowerShell.
4. Open http://localhost:8080 in your browser.

## Important notes
- This is a starter/demo application intended for local development and hackathon demonstration, not production deployment.
- Sessions are stored in application memory and are cleared when the server restarts. For production, use a persistent session store, HTTPS, CSRF protection, rate limiting, secure cookie settings, audit logging and stronger operational controls.
- The built-in Java HTTP server is intentionally used to avoid Maven and Tomcat, but it is lower-level than a full web framework.
- No JavaScript is used. Forms submit to Java server-side routes.
