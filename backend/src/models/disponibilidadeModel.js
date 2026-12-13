// Model: acesso à tabela disponibilidade.
const { pool } = require('../config/db');

async function listAll() {
  const [rows] = await pool.query(
    `SELECT dsp_dis_id AS dispositivo_id, dsp_data_inicio AS data_inicio,
            dsp_data_fim AS data_fim
     FROM disponibilidade`,
  );
  return rows;
}

module.exports = { listAll };
