-- ข้อ 5: Database Modeling for Shifts 

-- 1. ตารางพนักงาน
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    name VARCHAR(100)
);

-- 2. ตารางตารางงาน 
CREATE TABLE schedules (
    schedule_id INTEGER PRIMARY KEY,
    emp_id INTEGER,         -- ใครทำงาน 
    work_date DATE,         -- วันที่ทำงาน
    shift_type VARCHAR(10), -- 'DAY' หรือ 'NIGHT'
    allowance DECIMAL,      -- เบี้ยเลี้ยง 
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

-- 3. ตารางการสลับกะ (เก็บสถานะการอนุมัติ)
CREATE TABLE shift_swaps (
    swap_id INTEGER PRIMARY KEY AUTOINCREMENT,
    schedule_id INTEGER,    -- กะที่จะสลับ
    old_emp_id INTEGER,     -- เจ้าของกะเดิม
    new_emp_id INTEGER,     -- คนที่จะมาทำแทน
    status VARCHAR(20),     -- 'PENDING', 'APPROVED', 'REJECTED'
    approved_by INTEGER,    -- หัวหน้าที่กดอนุมัติ
    FOREIGN KEY (schedule_id) REFERENCES schedules(schedule_id),
    FOREIGN KEY (old_emp_id) REFERENCES employees(emp_id),
    FOREIGN KEY (new_emp_id) REFERENCES employees(emp_id)
);


