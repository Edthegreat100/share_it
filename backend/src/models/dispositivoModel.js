// Model: acesso à tabela dispositivo (e às tabelas que dependem dela).
const { pool } = require('../config/db');
const { ESTADO_ATUAL, CONDICAO_ATUAL } = require('./sqlFragments');

// Todos os dispositivos, com o nome do dono, a categoria e a condição atual.
async function listAll() {
  const [rows] = await pool.query(
    `SELECT d.dis_id AS id, d.dis_marca AS marca, d.dis_modelo AS modelo,
            d.dis_descricao AS descricao, ${CONDICAO_ATUAL} AS estado,
            d.dis_preco_dia AS preco_dia,
            d.dis_localizacao_aproximada AS localizacao_aproximada,
            d.dis_uti_id AS utilizador_id, u.uti_nome AS dono_nome,
            c.cat_nome AS categoria
     FROM dispositivo d
     JOIN utilizador u ON u.uti_id = d.dis_uti_id
     JOIN categoria c ON c.cat_id = d.dis_cat_id
     ORDER BY d.dis_id DESC`,
  );
  return rows;
}

async function findById(id) {
  const [rows] = await pool.query(
    `SELECT d.dis_id AS id, d.dis_preco_dia AS preco_dia, d.dis_uti_id AS utilizador_id,
            ${CONDICAO_ATUAL} AS estado
     FROM dispositivo d WHERE d.dis_id = ?`,
    [id],
  );
  return rows[0] || null;
}

// Regista uma nova condição no histórico (dispcondicao), com a data de hoje.
async function addCondition(connection, deviceId, condicao) {
  await connection.query(
    `INSERT INTO dispcondicao (dco_data, dco_dis_id, dco_con_id)
     SELECT CURDATE(), ?, con_id FROM condicao WHERE con_nome = ?`,
    [deviceId, condicao],
  );
}

// Cria o dispositivo, a primeira condição e uma disponibilidade de 365 dias,
// numa só transação. Devolve o id do dispositivo.
async function createWithAvailability({
  marca, modelo, descricao, estado, precoDia, localizacao, utilizadorId, categoriaId,
}) {
  const connection = await pool.getConnection();
  try {
    await connection.beginTransaction();
    const [result] = await connection.query(
      `INSERT INTO dispositivo
        (dis_marca, dis_modelo, dis_descricao, dis_preco_dia, dis_localizacao_aproximada,
         dis_morada_levantamento, dis_uti_id, dis_cat_id)
       VALUES (?, ?, ?, ?, ?, NULL, ?, ?)`,
      [marca, modelo, descricao, precoDia, localizacao, utilizadorId, categoriaId],
    );
    await addCondition(connection, result.insertId, estado);
    await connection.query(
      `INSERT INTO disponibilidade (dsp_data_inicio, dsp_data_fim, dsp_dis_id)
       VALUES (CURDATE(), DATE_ADD(CURDATE(), INTERVAL 365 DAY), ?)`,
      [result.insertId],
    );
    await connection.commit();
    return result.insertId;
  } catch (error) {
    await connection.rollback();
    throw error;
  } finally {
    connection.release();
  }
}

// Altera os dados do anúncio. Se a condição mudou, fica registada no histórico.
async function update(id, { marca, modelo, descricao, estado, precoDia, localizacao, categoriaId }) {
  const current = await findById(id);
  const connection = await pool.getConnection();
  try {
    await connection.beginTransaction();
    await connection.query(
      `UPDATE dispositivo
       SET dis_marca = ?, dis_modelo = ?, dis_descricao = ?, dis_preco_dia = ?,
           dis_localizacao_aproximada = ?, dis_cat_id = ?
       WHERE dis_id = ?`,
      [marca, modelo, descricao, precoDia, localizacao, categoriaId, id],
    );
    if (!current || current.estado !== estado) {
      await addCondition(connection, id, estado);
    }
    await connection.commit();
  } catch (error) {
    await connection.rollback();
    throw error;
  } finally {
    connection.release();
  }
}

// Número de reservas ainda por terminar (pendente, confirmada ou em curso).
async function countOpenReservations(id) {
  const [rows] = await pool.query(
    `SELECT COUNT(*) AS total
     FROM (SELECT ${ESTADO_ATUAL} AS estado FROM reserva r WHERE r.res_dis_id = ?) atual
     WHERE atual.estado IN ('pendente', 'confirmada', 'em_curso')`,
    [id],
  );
  return Number(rows[0].total);
}

// Remove o anúncio e tudo o que depende dele, numa só transação.
async function deleteWithData(id) {
  const connection = await pool.getConnection();
  try {
    await connection.beginTransaction();
    await connection.query('DELETE FROM rating WHERE rat_dis_id = ?', [id]);
    await connection.query(
      'DELETE FROM reservaestado WHERE ree_res_id IN (SELECT res_id FROM reserva WHERE res_dis_id = ?)',
      [id],
    );
    await connection.query('DELETE FROM reserva WHERE res_dis_id = ?', [id]);
    await connection.query('DELETE FROM fotografia WHERE fot_dis_id = ?', [id]);
    await connection.query('DELETE FROM disponibilidade WHERE dsp_dis_id = ?', [id]);
    await connection.query('DELETE FROM dispcondicao WHERE dco_dis_id = ?', [id]);
    await connection.query('DELETE FROM dispositivo WHERE dis_id = ?', [id]);
    await connection.commit();
  } catch (error) {
    await connection.rollback();
    throw error;
  } finally {
    connection.release();
  }
}

module.exports = {
  listAll,
  findById,
  createWithAvailability,
  update,
  countOpenReservations,
  deleteWithData,
};
