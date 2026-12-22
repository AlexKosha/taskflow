
-- =========================================
-- TASKFLOW SEED DATA
-- Initial demo data for TaskFlow
-- Run after schema.sql
-- =========================================

-- 1. USER
INSERT INTO users (
    username,
    email,
    password_hash
)
VALUES (
    'alex',
    'alex@example.com',
    'TEMP_HASH'
);

-- 2. TASK STATUSES
INSERT INTO task_status (status_name)
VALUES ('Pending');

INSERT INTO task_status (status_name)
VALUES ('In Progress');

INSERT INTO task_status (status_name)
VALUES ('Completed');

-- 3. PRIORITIES
INSERT INTO priorities (priority_name)
VALUES ('Low');

INSERT INTO priorities (priority_name)
VALUES ('Medium');

INSERT INTO priorities (priority_name)
VALUES ('High');

-- 4. SHIFTS
INSERT INTO shifts (shift_id, shift_name, shift_date)
VALUES (1, 'Shift A', DATE '2026-12-28');

INSERT INTO shifts (shift_id, shift_name, shift_date)
VALUES (2, 'Shift B', DATE '2026-12-28');

INSERT INTO shifts (shift_id, shift_name, shift_date)
VALUES (3, 'Shift C', DATE '2026-12-28');

-- 5. TASK 1
INSERT INTO tasks (
    user_id,
    title,
    description,
    status_id,
    priority_id,
    due_date,
    shift_id
)
SELECT
    u.user_id,
    'Check warehouse equipment',
    'Inspect equipment before starting the shift',
    s.status_id,
    p.priority_id,
    DATE '2026-12-28',
    sh.shift_id
FROM users u
CROSS JOIN task_status s
CROSS JOIN priorities p
CROSS JOIN shifts sh
WHERE u.username = 'alex'
AND s.status_name = 'In Progress'
AND p.priority_name = 'Medium'
AND sh.shift_name = 'Shift C'
AND sh.shift_date = DATE '2026-12-28';

-- 6. TASK 2
INSERT INTO tasks (
    user_id,
    title,
    description,
    status_id,
    priority_id,
    due_date,
    shift_id
)
SELECT
    u.user_id,
    'Check inventory records',
    'Review inventory records for accuracy',
    s.status_id,
    p.priority_id,
    DATE '2026-12-28',
    sh.shift_id
FROM users u
CROSS JOIN task_status s
CROSS JOIN priorities p
CROSS JOIN shifts sh
WHERE u.username = 'alex'
AND s.status_name = 'Pending'
AND p.priority_name = 'High'
AND sh.shift_name = 'Shift A'
AND sh.shift_date = DATE '2026-12-28';

COMMIT;
