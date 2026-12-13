// Ligação ao MySQL (pool partilhado por todos os models).
const mysql = require('mysql2/promise');

const pool = mysql.createPool({
  host: process.env.DB_HOST || '127.0.0.1',
  port: Number(process.env.DB_PORT || 3306),
  user: process.env.DB_USER || 'root',
  password: process.env.DB_PASSWORD || '',
  database: process.env.DB_NAME || 'share_it',
  waitForConnections: true,
  connectionLimit: 10,
  dateStrings: true,
});

module.exports = { pool };
