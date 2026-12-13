// Model: acesso à tabela categoria.
const { pool } = require('../config/db');

async function listNames() {
  const [rows] = await pool.query('SELECT cat_nome AS nome FROM categoria ORDER BY cat_nome');
  return rows.map((row) => row.nome);
}

async function findByName(nome) {
  const [rows] = await pool.query(
    'SELECT cat_id AS id FROM categoria WHERE cat_nome = ? LIMIT 1',
    [nome],
  );
  return rows[0] || null;
}

module.exports = { listNames, findByName };
