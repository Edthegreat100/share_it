// Model: acesso à tabela utilizador.
// As colunas têm o prefixo uti_; os AS devolvem nomes simples ao resto da API.
const { pool } = require('../config/db');

const COLUNAS = `uti_id AS id, uti_nome AS nome, uti_email AS email,
  uti_localizacao_aproximada AS localizacao_aproximada`;

async function findById(id) {
  const [rows] = await pool.query(`SELECT ${COLUNAS} FROM utilizador WHERE uti_id = ?`, [id]);
  return rows[0] || null;
}

async function findByEmail(email) {
  const [rows] = await pool.query(
    `SELECT ${COLUNAS}, uti_palavra_passe_hash AS palavra_passe_hash
     FROM utilizador WHERE uti_email = ?`,
    [email],
  );
  return rows[0] || null;
}

// Devolve o id do utilizador criado.
async function create({ nome, email, hash, localizacao }) {
  const [result] = await pool.query(
    `INSERT INTO utilizador (uti_nome, uti_email, uti_palavra_passe_hash, uti_localizacao_aproximada)
     VALUES (?, ?, ?, ?)`,
    [nome, email, hash, localizacao],
  );
  return result.insertId;
}

// Altera o nome e a zona aproximada do utilizador.
async function updateProfile(id, { nome, localizacao }) {
  await pool.query(
    'UPDATE utilizador SET uti_nome = ?, uti_localizacao_aproximada = ? WHERE uti_id = ?',
    [nome, localizacao, id],
  );
}

async function listPasswordHashes() {
  const [rows] = await pool.query(
    'SELECT uti_id AS id, uti_palavra_passe_hash AS palavra_passe_hash FROM utilizador',
  );
  return rows;
}

async function updatePasswordHash(id, hash) {
  await pool.query('UPDATE utilizador SET uti_palavra_passe_hash = ? WHERE uti_id = ?', [hash, id]);
}

// Apaga a conta e tudo o que depende dela, numa transação (RGPD).
async function deleteWithData(id) {
  const meusDispositivos = 'SELECT dis_id FROM dispositivo WHERE dis_uti_id = ?';
  const minhasReservas = `SELECT res_id FROM reserva
    WHERE res_uti_id = ? OR res_dis_id IN (${meusDispositivos})`;
  const connection = await pool.getConnection();
  try {
    await connection.beginTransaction();
    await connection.query(
      `DELETE FROM rating WHERE rat_uti_id = ? OR rat_dis_id IN (${meusDispositivos})`,
      [id, id],
    );
    await connection.query(
      `DELETE FROM reservaestado WHERE ree_res_id IN (${minhasReservas})`,
      [id, id],
    );
    await connection.query(
      `DELETE FROM reserva WHERE res_uti_id = ? OR res_dis_id IN (${meusDispositivos})`,
      [id, id],
    );
    for (const tabela of [
      ['fotografia', 'fot_dis_id'],
      ['disponibilidade', 'dsp_dis_id'],
      ['dispcondicao', 'dco_dis_id'],
    ]) {
      await connection.query(
        `DELETE FROM ${tabela[0]} WHERE ${tabela[1]} IN (${meusDispositivos})`,
        [id],
      );
    }
    await connection.query('DELETE FROM dispositivo WHERE dis_uti_id = ?', [id]);
    await connection.query('DELETE FROM utilizador WHERE uti_id = ?', [id]);
    await connection.commit();
  } catch (error) {
    await connection.rollback();
    throw error;
  } finally {
    connection.release();
  }
}

module.exports = {
  findById,
  findByEmail,
  create,
  updateProfile,
  listPasswordHashes,
  updatePasswordHash,
  deleteWithData,
};
