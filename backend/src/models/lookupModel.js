// Model: tabelas de valores fixos (estado das reservas e condição dos dispositivos).
const { pool } = require('../config/db');
const { condicoes } = require('../config/condicoes');
const { statusToApp } = require('../config/estados');

// Ao arrancar, garante que as tabelas estado e condicao têm todos os nomes
// que a API usa (não apaga nem altera os que já existem).
async function ensureLookups() {
  for (const nome of Object.keys(statusToApp)) {
    await pool.query(
      `INSERT INTO estado (est_nome)
       SELECT ? FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM estado WHERE est_nome = ?)`,
      [nome, nome],
    );
  }
  for (const nome of Object.keys(condicoes)) {
    await pool.query(
      `INSERT INTO condicao (con_nome)
       SELECT ? FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM condicao WHERE con_nome = ?)`,
      [nome, nome],
    );
  }
}

module.exports = { ensureLookups };
