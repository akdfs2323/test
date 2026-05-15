const { processPayroll } = require('./ข้อ1_payroll_fixed');

// สร้าง Mock Database จำลอง
const mockDb = {
    query: async (sql, params) => {
        console.log('--- Database Log ---');
        console.log('SQL:', sql.trim());
        console.log('Params:', params);
        console.log('--------------------\n');
    }
};

async function runTest() {
    console.log('=== เริ่มต้นทดสอบระบบคำนวณเงินเดือน (ข้อ 1 Fixed) ===\n');

    // ตัวอย่างที่ 1: พนักงานทั่วไป
    console.log('[Test 1] พนักงาน A: เงินเดือน 30,000, OT 10 ชม.');
    const net1 = await processPayroll(mockDb, 101, 30000, 10);
    console.log(`ผลลัพธ์: เงินโอนสุทธิ ${net1} บาท (คาดหวัง: 30375)\n`);

    // ตัวอย่างที่ 2: ทดสอบ Floating Point
    console.log('[Test 2] พนักงาน B: เงินเดือน 15,000.55, OT 5.5 ชม.');
    const net2 = await processPayroll(mockDb, 102, 15000.55, 5.5);
    console.log(`ผลลัพธ์: เงินโอนสุทธิ ${net2} บาท\n`);

    console.log('=== จบการทดสอบ ===');
}

runTest().catch(console.error);
