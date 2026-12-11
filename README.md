# Gym Management Database

## **Project Overview**

The Gym Management Database is a MySQL-based database project designed to manage gym members, monthly memberships, membership payments, trainers, fitness classes, class bookings, and attendance.

## **Technologies Used**

- **MySQL 8**
- **MySQL Workbench**
- **SQL**

## **Database Tables**

### **1. Members**
Stores gym member information.

- `member_id` (PK)
- `name`
- `phone` (Unique)
- `created_at`

### **2. Membership**
Stores membership details for gym members.

- `membership_id` (PK)
- `member_id` (FK)
- `start_date`
- `end_date`
- `status` (active, paused, cancelled)
- `created_at`
- `monthly_fee`

### **3. Membership_Payments**
Stores monthly membership payment records.

- `payment_id` (PK)
- `membership_id` (FK)
- `amount`
- `payment_date`
- `payment_method` (cash, UPI, card, bank)
- `payment_status` (paid, pending, failed)

### **4. Trainers**
Stores gym trainer information.

- `trainer_id` (PK)
- `name`
- `phone` (Unique)
- `status` (active, onLeave)

### **5. Classes**
Stores fitness class schedules and details.

- `class_id` (PK)
- `trainer_id` (FK)
- `class_name`
- `class_date`
- `start_time`
- `end_time`
- `max_capacity`
- `status` (scheduled, completed, cancelled)
- `created_at`

### **6. Bookings**
Stores member class bookings and attendance.

- `booking_id` (PK)
- `member_id` (FK)
- `class_id` (FK)
- `booking_date`
- `status` (booked, cancelled, waiting)
- `attendance_status` (present, absent)

## **Database Relationships**

- One member can have multiple memberships.
- One membership can have multiple payment records.
- One trainer can conduct multiple classes.
- One member can book multiple classes.
- One class can have multiple member bookings.
- Members and Classes have a many-to-many relationship through Bookings.



## **Project Objective**

To design a relational database for gym management and practice real-world SQL concepts such as database design, primary and foreign keys, constraints, relationships, joins, and aggregate functions.

## **Author**

Pragna Vaghasiya
