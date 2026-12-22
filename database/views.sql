
-- =========================================
-- TASKFLOW VIEWS
-- =========================================

-- 1. Detailed task information
CREATE OR REPLACE VIEW task_details AS
SELECT
    t.task_id,
    t.user_id,
    t.title,
    t.description,
    s.status_name,
    p.priority_name,
    sh.shift_name,
    sh.shift_date,
    t.due_date,
    t.created_at
FROM tasks t
JOIN task_status s ON t.status_id = s.status_id
JOIN priorities p ON t.priority_id = p.priority_id
JOIN shifts sh ON t.shift_id = sh.shift_id;


-- 2. Total number of tasks
CREATE OR REPLACE VIEW task_total_summary AS
SELECT
    COUNT(*) AS total_tasks
FROM tasks;


-- 3. Tasks grouped by status
CREATE OR REPLACE VIEW task_status_summary AS
SELECT
    s.status_id,
    s.status_name,
    COUNT(t.task_id) AS total_tasks
FROM task_status s
LEFT JOIN tasks t
    ON s.status_id = t.status_id
GROUP BY
    s.status_id,
    s.status_name;


-- 4. Tasks grouped by priority
CREATE OR REPLACE VIEW task_priority_summary AS
SELECT
    p.priority_id,
    p.priority_name,
    COUNT(t.task_id) AS total_tasks
FROM priorities p
LEFT JOIN tasks t
    ON p.priority_id = t.priority_id
GROUP BY
    p.priority_id,
    p.priority_name;


-- 5. Tasks grouped by shift
CREATE OR REPLACE VIEW task_shift_summary AS
SELECT
    sh.shift_id,
    sh.shift_name,
    COUNT(t.task_id) AS total_tasks
FROM shifts sh
LEFT JOIN tasks t
    ON sh.shift_id = t.shift_id
GROUP BY
    sh.shift_id,
    sh.shift_name;


-- 6. Overdue tasks
CREATE OR REPLACE VIEW task_overdue_summary AS
SELECT
    COUNT(*) AS overdue_tasks
FROM tasks
WHERE due_date < TRUNC(SYSDATE)
AND status_id <> 3;
