/*Create a Database*/

CREATE DATABASE StaffAttendance;
Use StaffAttendance;

/*Table with data*/

CREATE TABLE Staff(
staff_id INT auto_increment PRIMARY KEY,
first_name VARCHAR(100) NOT NULL,
last_name VARCHAR(100) NOT NULL,
email VARCHAR(250) NOT NULL,
role VARCHAR(50) NOT NULL,
phone_number VARCHAR(50)
);

/*ATTENDANCE TABLE*/

CREATE TABLE Attendance(
	attendance_id INT auto_increment PRIMARY KEY,
    staff_id INT NOT NULL,
    date DATE NOT NULL,
    report_timr TIME,
    leave_time TIME,
    STATUS  ENUM('Present','Absent','Late','Early Leave') DEFAULT 'Present',
    FOREIGN KEY (staff_id) REFERENCES Staff(staff_id)
    );
    

