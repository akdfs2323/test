-- สร้างตารางจำลอง
CREATE TABLE attendance (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    emp_id INTEGER,
    clock_in DATETIME
);

-- เพิ่มข้อมูลทดสอบ
INSERT INTO attendance (emp_id, clock_in) VALUES (1, '2026-03-18 21:50:00'); -- มาก่อนเวลาเยอะ
INSERT INTO attendance (emp_id, clock_in) VALUES (2, '2026-03-18 22:10:00'); -- มาสายกะแรก (แต่ไม่ถึงเที่ยงคืน)
INSERT INTO attendance (emp_id, clock_in) VALUES (3, '2026-03-19 00:00:00'); -- มาเที่ยงคืนเป๊ะ
INSERT INTO attendance (emp_id, clock_in) VALUES (4, '2026-03-19 00:10:00'); -- มาสายหลังเที่ยงคืน (เป้าหมาย)
INSERT INTO attendance (emp_id, clock_in) VALUES (5, '2026-03-19 04:55:00'); -- มาเกือบจบกะ (เป้าหมาย)
INSERT INTO attendance (emp_id, clock_in) VALUES (6, '2026-03-19 06:00:00'); -- มาหลังจบกะ

-- รัน Query จากข้อ 2
SELECT '--- ผลลัพธ์ Query ข้อ 2 ---' AS header;
SELECT 
    emp_id, 
    clock_in
FROM 
    attendance
WHERE 
    clock_in BETWEEN '2026-03-18 22:00:00' AND '2026-03-19 05:00:00'
    AND clock_in > '2026-03-19 00:05:00';
