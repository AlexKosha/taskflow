
-- =========================================
-- TASKFLOW PL/SQL PROCEDURES
-- =========================================

-- 1. Update task status
CREATE OR REPLACE PROCEDURE update_task_status(
    p_task_id IN NUMBER,
    p_status_id IN NUMBER
)
AS
BEGIN
    UPDATE tasks
    SET status_id = p_status_id
    WHERE task_id = p_task_id;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Task not found');
    END IF;
END;
/


-- 2. Create a new task
CREATE OR REPLACE PROCEDURE create_task(
    p_user_id IN NUMBER,
    p_title IN VARCHAR2,
    p_description IN VARCHAR2,
    p_status_id IN NUMBER,
    p_priority_id IN NUMBER,
    p_due_date IN DATE,
    p_shift_id IN NUMBER
)
AS
BEGIN
    INSERT INTO tasks (
        user_id,
        title,
        description,
        status_id,
        priority_id,
        due_date,
        shift_id
    )
    VALUES (
        p_user_id,
        p_title,
        p_description,
        p_status_id,
        p_priority_id,
        p_due_date,
        p_shift_id
    );
END;
/
