// Rotas /api/categorias
const express = require('express');
const controller = require('../controllers/categoriaController');
const { requireUser } = require('../middleware/auth');
const { asyncRoute } = require('../middleware/errors');

const router = express.Router();

router.get('/', requireUser, asyncRoute(controller.listar));

module.exports = router;
