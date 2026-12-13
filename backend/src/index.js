// Ponto de entrada: lê o .env, testa a ligação ao MySQL e arranca a API.
require('dotenv').config();

const app = require('./app');
const { pool } = require('./config/db');
const { repairPlaceholderPasswords } = require('./services/passwordService');
const { ensureLookups } = require('./models/lookupModel');

const port = Number(process.env.PORT || 3000);

async function main() {
  await pool.query('SELECT 1');
  await repairPlaceholderPasswords();
  await ensureLookups();
  app.listen(port, '0.0.0.0', () => {
    console.log(`API Share IT em http://localhost:${port}`);
  });
}

main().catch((error) => {
  console.error('Não foi possível ligar ao MySQL.', error.message);
  process.exit(1);
});
