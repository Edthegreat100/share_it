// Model: acesso à tabela rating (avaliação de um dispositivo por um utilizador).
const { pool } = require('../config/db');

async function create({ nota, comentario, utilizadorId, dispositivoId }) {
  const [result] = await pool.query(
    `INSERT INTO rating (rat_valor, rat_comentario, rat_data, rat_uti_id, rat_dis_id)
     VALUES (?, ?, CURDATE(), ?, ?)`,
    [nota, comentario, utilizadorId, dispositivoId],
  );
  return result.insertId;
}

// Ids dos dispositivos que este utilizador já avaliou.
async function devicesRatedBy(userId) {
  const [rows] = await pool.query('SELECT rat_dis_id FROM rating WHERE rat_uti_id = ?', [userId]);
  return new Set(rows.map((row) => row.rat_dis_id));
}

// Média e número de avaliações de cada dispositivo: Map id -> { media, total }.
async function deviceSummaries() {
  const [rows] = await pool.query(
    'SELECT rat_dis_id, AVG(rat_valor) AS media, COUNT(*) AS total FROM rating GROUP BY rat_dis_id',
  );
  return new Map(
    rows.map((row) => [row.rat_dis_id, { media: Number(row.media), total: Number(row.total) }]),
  );
}

// Média das avaliações recebidas pelos dispositivos de um dono.
async function ownerSummary(userId) {
  const [rows] = await pool.query(
    `SELECT AVG(rt.rat_valor) AS media, COUNT(*) AS total
     FROM rating rt JOIN dispositivo d ON d.dis_id = rt.rat_dis_id
     WHERE d.dis_uti_id = ?`,
    [userId],
  );
  return { media: Number(rows[0].media || 0), total: Number(rows[0].total) };
}

// Opiniões de um dispositivo, das mais recentes para as mais antigas.
async function listForDevice(deviceId) {
  const [rows] = await pool.query(
    `SELECT rt.rat_id AS id, rt.rat_valor AS nota, rt.rat_comentario AS comentario,
            rt.rat_data AS data, u.uti_nome AS autor
     FROM rating rt JOIN utilizador u ON u.uti_id = rt.rat_uti_id
     WHERE rt.rat_dis_id = ?
     ORDER BY rt.rat_data DESC, rt.rat_id DESC`,
    [deviceId],
  );
  return rows;
}

module.exports = { create, devicesRatedBy, deviceSummaries, ownerSummary, listForDevice };
