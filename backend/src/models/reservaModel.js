// Model: acesso às tabelas reserva e reservaestado.
// O estado de uma reserva não é uma coluna: cada mudança acrescenta uma linha
// a reservaestado e o estado atual é a linha mais recente.
const { pool } = require('../config/db');
const { ESTADO_ATUAL } = require('./sqlFragments');

const COLUNAS = `r.res_id AS id, ${ESTADO_ATUAL} AS estado,
  r.res_preco_total AS preco_total, r.res_data_inicio AS data_inicio,
  r.res_data_fim AS data_fim, r.res_token_levantamento AS token_levantamento,
  r.res_token_devolucao AS token_devolucao, r.res_estado_ao_levantar AS estado_ao_levantar,
  r.res_estado_ao_devolver AS estado_ao_devolver, r.res_uti_id AS utilizador_id,
  r.res_dis_id AS dispositivo_id`;

// Reservas que ocupam o calendário (não canceladas nem recusadas).
async function listActive() {
  const [rows] = await pool.query(
    `SELECT * FROM (
       SELECT r.res_dis_id AS dispositivo_id, r.res_data_inicio AS data_inicio,
              r.res_data_fim AS data_fim, ${ESTADO_ATUAL} AS estado
       FROM reserva r
     ) atual
     WHERE atual.estado NOT IN ('cancelada', 'recusada')`,
  );
  return rows;
}

// Reservas em que o utilizador é arrendatário ou dono do dispositivo.
async function listForUser(userId) {
  const [rows] = await pool.query(
    `SELECT ${COLUNAS}, a.uti_nome AS arrendatario_nome,
            d.dis_uti_id AS dono_id, dono.uti_nome AS dono_nome
     FROM reserva r
     JOIN utilizador a ON a.uti_id = r.res_uti_id
     JOIN dispositivo d ON d.dis_id = r.res_dis_id
     JOIN utilizador dono ON dono.uti_id = d.dis_uti_id
     WHERE r.res_uti_id = ? OR d.dis_uti_id = ?
     ORDER BY r.res_id DESC`,
    [userId, userId],
  );
  return rows;
}

async function findWithOwner(id) {
  const [rows] = await pool.query(
    `SELECT ${COLUNAS}, d.dis_uti_id AS dono_id
     FROM reserva r
     JOIN dispositivo d ON d.dis_id = r.res_dis_id
     WHERE r.res_id = ?`,
    [id],
  );
  return rows[0] || null;
}

// Acrescenta um estado ao histórico da reserva.
async function addState(connection, id, estado) {
  await connection.query(
    `INSERT INTO reservaestado (ree_datahora, ree_res_id, ree_est_id)
     SELECT NOW(), ?, est_id FROM estado WHERE est_nome = ?`,
    [id, estado],
  );
}

// Corre várias escritas numa transação.
async function inTransaction(work) {
  const connection = await pool.getConnection();
  try {
    await connection.beginTransaction();
    const result = await work(connection);
    await connection.commit();
    return result;
  } catch (error) {
    await connection.rollback();
    throw error;
  } finally {
    connection.release();
  }
}

// Cria um pedido pendente. Devolve o id da reserva.
async function create({ precoTotal, dataInicio, dataFim, tokenLevantamento, tokenDevolucao, utilizadorId, dispositivoId }) {
  return inTransaction(async (connection) => {
    const [result] = await connection.query(
      `INSERT INTO reserva
        (res_preco_total, res_data_inicio, res_data_fim, res_token_levantamento,
         res_token_devolucao, res_uti_id, res_dis_id)
       VALUES (?, ?, ?, ?, ?, ?, ?)`,
      [precoTotal, dataInicio, dataFim, tokenLevantamento, tokenDevolucao, utilizadorId, dispositivoId],
    );
    await addState(connection, result.insertId, 'pendente');
    return result.insertId;
  });
}

async function updateState(id, estado) {
  await addState(pool, id, estado);
}

async function confirmPickup(id, estadoAparelho) {
  await inTransaction(async (connection) => {
    await connection.query(
      'UPDATE reserva SET res_estado_ao_levantar = ? WHERE res_id = ?',
      [estadoAparelho, id],
    );
    await addState(connection, id, 'em_curso');
  });
}

async function confirmReturn(id, estadoAparelho) {
  await inTransaction(async (connection) => {
    await connection.query(
      'UPDATE reserva SET res_estado_ao_devolver = ? WHERE res_id = ?',
      [estadoAparelho, id],
    );
    await addState(connection, id, 'concluida');
  });
}

module.exports = {
  listActive,
  listForUser,
  findWithOwner,
  create,
  updateState,
  confirmPickup,
  confirmReturn,
};
