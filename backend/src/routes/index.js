// Junta todas as rotas da API debaixo de /api.
const express = require('express');
const { pool } = require('../config/db');
const { asyncRoute } = require('../middleware/errors');

const router = express.Router();

router.get('/saude', asyncRoute(async (req, res) => {
  await pool.query('SELECT 1');
  res.json({ ok: true, base: process.env.DB_NAME || 'share_it' });
}));

router.use('/auth', require('./authRoutes'));
router.use('/categorias', require('./categoriaRoutes'));
router.use('/dispositivos', require('./dispositivoRoutes'));
router.use('/reservas', require('./reservaRoutes'));

module.exports = router;
