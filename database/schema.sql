
-- =========================================
-- TASKFLOW DATABASE SCHEMA
-- =========================================

-- 1. USERS
CREATE TABLE users (
    user_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    username VARCHAR2(50) NOT NULL UNIQUE,
    email VARCHAR2(100) NOT NULL UNIQUE,
    password_hash VARCHAR2(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

-- 2. TASK STATUS
CREATE TABLE task_status (
    status_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    status_name VARCHAR2(30) NOT NULL UNIQUE
);

-- 3. PRIORITIES
CREATE TABLE priorities (
    priority_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    priority_name VARCHAR2(30) NOT NULL UNIQUE
);

-- 4. SHIFTS
CREATE TABLE shifts (
    shift_id NUMBER PRIMARY KEY,
    shift_name VARCHAR2(20) NOT NULL,
    shift_date DATE NOT NULL
);

-- 5. TASKS
CREATE TABLE tasks (
    task_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id NUMBER NOT NULL REFERENCES users(user_id),
    title VARCHAR2(150) NOT NULL,
    description VARCHAR2(1000),
    status_id NUMBER NOT NULL REFERENCES task_status(status_id),
    priority_id NUMBER NOT NULL REFERENCES priorities(priority_id),
    due_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    shift_id NUMBER REFERENCES shifts(shift_id)
);
