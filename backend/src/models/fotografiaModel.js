// Model: acesso à tabela fotografia.
const { pool } = require('../config/db');

const COLUNAS = 'fot_id AS id, fot_url AS url, fot_ordem AS ordem, fot_dis_id AS dispositivo_id';

async function listAll() {
  const [rows] = await pool.query(
    `SELECT ${COLUNAS} FROM fotografia ORDER BY fot_dis_id, fot_ordem`,
  );
  return rows;
}

async function countForDevice(deviceId) {
  const [rows] = await pool.query(
    `SELECT COUNT(*) AS total, COALESCE(MAX(fot_ordem), 0) AS maior
     FROM fotografia WHERE fot_dis_id = ?`,
    [deviceId],
  );
  return { total: Number(rows[0].total), maior: Number(rows[0].maior) };
}

async function findById(id) {
  const [rows] = await pool.query(`SELECT ${COLUNAS} FROM fotografia WHERE fot_id = ?`, [id]);
  return rows[0] || null;
}

async function create({ url, ordem, dispositivoId }) {
  const [result] = await pool.query(
    'INSERT INTO fotografia (fot_url, fot_ordem, fot_dis_id) VALUES (?, ?, ?)',
    [url, ordem, dispositivoId],
  );
  return result.insertId;
}

async function remove(id) {
  await pool.query('DELETE FROM fotografia WHERE fot_id = ?', [id]);
}

module.exports = { listAll, countForDevice, findById, create, remove };
