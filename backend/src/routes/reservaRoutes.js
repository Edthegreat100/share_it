// Rotas /api/reservas
const express = require('express');
const controller = require('../controllers/reservaController');
const { requireUser } = require('../middleware/auth');
const { asyncRoute } = require('../middleware/errors');

const router = express.Router();

router.get('/', requireUser, asyncRoute(controller.listar));
router.post('/', requireUser, asyncRoute(controller.criar));
router.post('/:id/cancelar', requireUser, asyncRoute(controller.cancelar));
router.post('/:id/aceitar', requireUser, asyncRoute(controller.aceitar));
router.post('/:id/recusar', requireUser, asyncRoute(controller.recusar));
router.post('/:id/levantamento', requireUser, asyncRoute(controller.levantamento));
router.post('/:id/devolucao', requireUser, asyncRoute(controller.devolucao));
router.post('/:id/avaliacao', requireUser, asyncRoute(controller.avaliar));

module.exports = router;
