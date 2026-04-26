# Training Management System (TMS)

## Setup Instructions

### 1. Database Setup
1. Open MySQL Workbench or any MySQL client
2. Run the `tms_db.sql` file:
   ```
   mysql -u root -p < tms_db.sql
   ```
   Or paste it directly in MySQL Workbench and execute it.

### 2. Update Database Password
Open `src/main/resources/hibernate.cfg.xml` and update:
```xml
<property name="hibernate.connection.password">YOUR_MYSQL_PASSWORD</property>
```

### 3. Import into Eclipse
1. File → Import → Existing Maven Projects
2. Browse to this folder → Finish
3. Right-click project → Maven → Update Project

### 4. Deploy on Tomcat
1. Right-click project → Run As → Run on Server
2. Select Apache Tomcat 10.x
3. Access at: http://localhost:8080/tms/

### Default Login
- **Admin:** admin@tms.com / admin123

### Workflow
1. Login as Admin → Add Instructors → Add Courses
2. Trainees self-register at /register
3. Instructors manage course units, materials, questions, assessments
4. Trainees enroll, pay, access materials, take assessments
5. Instructors grant completion → Certificates auto-generated
