
async function processPayroll(db, empId, baseSalary, otHours) {

    const sso = Math.round(baseSalary * 0.05 * 100) / 100;
    
    const hourlyRate = baseSalary / 30 / 8;
    const otRate = hourlyRate * 1.5;
    const gross = baseSalary + (otHours * otRate);
    

    const net = Math.round((gross - sso) * 100) / 100;

    const sql = `
        UPDATE salaries 
        SET balance = balance + ? 
        WHERE emp_id = ?
    `;

    await db.query(sql, [net, empId]);

    return net;
}


