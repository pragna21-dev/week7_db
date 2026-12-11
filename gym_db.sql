/*We have members who pay monthly. Members book classes. 
Each class has a trainer, a time, and a maximum number of people.
 We want to know which classes are most popular, which members have not attended in a month, and how much revenue each trainer's classes bring in.*/

-- create database gym_db
use gym_db;
-- create table members(
-- member_id int primary key auto_increment,
-- name varchar(100) not null,
-- phone varchar(15)not null unique,
-- created_at datetime DEFAULT current_timestamp );
-- INSERT INTO members (name, phone)
-- VALUES
-- ('Pragna Patel',  '9876543210'),
-- ('Rahul Shah',  '9876543211'),
-- ('Jiya Desai',  '9876543212'),
-- ('Amit Joshi',  '9876543213');
-- SELECT * FROM members;
	-- create table memberships(
-- 	membership_id  int primary key auto_increment,
-- 	member_id int not null,
-- 	start_date DATE not null,
-- 	end_date DATE not null,
-- 	  status ENUM('active', 'paused', 'cancelled') DEFAULT 'active',
-- 	created_at datetime DEFAULT current_timestamp,
--     FOREIGN KEY (member_id)	REFERENCES members(member_id)	   
--     );
-- INSERT INTO memberships
-- (member_id, start_date, end_date, status)
-- VALUES
-- (1, '2026-12-01', '2026-12-31', 'active'),
-- (2, '2026-12-01', '2027-02-28', 'active'),
-- (3, '2026-11-01', '2026-11-30', 'paused'),
-- (4, '2026-12-01', '2026-12-31', 'active');

--  create table payment_member (
-- 	payment_id   int primary key auto_increment,
-- 	membership_id  int not null,
--     amount decimal(10,2) not null CHECK (amount >= 0),
--     payment_date  datetime default current_timestamp,
--     payment_method ENUM('cash', 'UPI', 'card', 'bank') not null,
-- 	payment_status ENUM('paid', 'pending', 'failed') DEFAULT 'pending',
--      FOREIGN KEY (membership_id) REFERENCES memberships(membership_id))
-- INSERT INTO payment_member
-- (membership_id, amount, payment_method, payment_status)
-- VALUES
-- (5, 1500.00, 'UPI', 'paid'),
-- (6, 4000, 'card', 'paid'),
-- (7, 1500.00, 'cash', 'paid'),
-- (8, 1500.00, 'UPI', 'pending');

-- select * from payment_member
-- create table Trainers(
--  trainer_id  int primary key auto_increment,
--  name VARCHAR(100) NOT NULL,  
--     phone VARCHAR(15) UNIQUE,
-- 	status ENUM('active', 'inactive') DEFAULT 'active',
--     created_at datetime DEFAULT current_timestamp )
-- INSERT INTO trainers(name, phone)
-- VALUES
-- ('Amit Patel',  '9876543210'),
-- ('Rahul Shah',  '9876543211'),
-- ('Neha Desai',  '9876543212'),
-- ('Karan Joshi', '9876543213');

-- create table classes (
-- class_id   int primary key auto_increment,
-- trainer_id INT NOT NULL,
--     class_name VARCHAR(100) NOT NULL,
--     class_date DATE NOT NULL,
--     start_time TIME NOT NULL,
--     end_time TIME NOT NULL,
--     max_capacity INT NOT NULL  CHECK (max_capacity > 0),
--     status ENUM('scheduled', 'completed', 'cancelled')
--         DEFAULT 'scheduled',
--     created_at datetime DEFAULT current_timestamp,
--     CONSTRAINT fk_class_trainer
--         FOREIGN KEY (trainer_id)
--         REFERENCES trainers(trainer_id)
--     )
-- INSERT INTO classes
-- (trainer_id, class_name, class_date, start_time, end_time, max_capacity, status)
-- VALUES
-- (1, 'Morning Yoga', '2026-12-11', '07:00:00', '08:00:00', 20, 'scheduled'),
-- (2, 'Zumba', '2026-12-11', '08:00:00', '09:00:00', 15, 'scheduled'),
-- (3, 'Weight Lifting', '2026-12-11', '10:00:00', '11:00:00', 12, 'scheduled'),
-- (1, 'Evening Yoga', '2026-12-11', '18:00:00', '19:00:00', 20, 'scheduled'),
-- (4, 'Night yoga', '2026-12-12', '10:00:00', '11:00:00', 15, 'scheduled');

-- create table bookings (
--  booking_id  int primary key auto_increment,
--  member_id INT NOT NULL,
--     class_id INT NOT NULL,
--     booking_date DATETIME DEFAULT CURRENT_TIMESTAMP,
--     status ENUM('booked', 'cancelled', 'waitlisted')
--         DEFAULT 'booked',
--          FOREIGN KEY (member_id)
--         REFERENCES members(member_id),
--          FOREIGN KEY (class_id)
--         REFERENCES classes(class_id))
-- INSERT INTO bookings
-- (member_id, class_id, status)
-- VALUES
-- (1, 1, 'booked'),(2, 1, 'booked'),(3, 1, 'booked'),(1, 2, 'booked'),
-- (2, 2, 'booked'),(4, 3, 'booked'),(3, 4, 'booked'),(4, 5, 'booked');
-- create table attendance (
--     attendance_id int primary key auto_increment,
--     booking_id INT NOT NULL UNIQUE,
--     attendance_status ENUM('present', 'absent') NOT NULL,
--     marked_at DATETIME DEFAULT CURRENT_TIMESTAMP,
--     FOREIGN KEY (booking_id)
-- 	REFERENCES bookings(booking_id)
-- );
-- INSERT INTO attendance
-- (booking_id, attendance_status)
-- VALUES(1, 'present'),(2, 'absent'),(3, 'present'),(4, 'absent'),(5, 'present');

-- 1.Mmost popular classes
-- select c.class_name,count(b.booking_id) as total_attand  from classes c join bookings b on c.class_id=b.class_id 
--  WHERE b.attendance_status = 'present' group by c.class_name order by total_attand desc

-- 2.members who have not attended in a month 
-- SELECT  m.member_id,m.name, b.attendance_status,c.class_date
-- FROM members m
-- JOIN bookings b ON m.member_id = b.member_id
-- JOIN classes c ON b.class_id = c.class_id
-- WHERE b.attendance_status = 'absent'
-- AND c.class_date >= DATE_SUB(CURDATE(), INTERVAL 1 MONTH)
-- AND c.class_date < CURDATE();

-- ALTER TABLE memberships
-- ADD COLUMN monthly_fee DECIMAL(10,2) NOT NULL DEFAULT 0.00;

select * from memberships
