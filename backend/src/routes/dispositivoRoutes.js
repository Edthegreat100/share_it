// Rotas /api/dispositivos
const express = require('express');
const controller = require('../controllers/dispositivoController');
const { requireUser } = require('../middleware/auth');
const { asyncRoute } = require('../middleware/errors');

const router = express.Router();

router.get('/', requireUser, asyncRoute(controller.listar));
router.post('/', requireUser, asyncRoute(controller.criar));
router.patch('/:id', requireUser, asyncRoute(controller.atualizar));
router.delete('/:id', requireUser, asyncRoute(controller.remover));
router.get('/:id/avaliacoes', requireUser, asyncRoute(controller.avaliacoes));
router.post('/:id/fotografias', requireUser, asyncRoute(controller.adicionarFotografia));
router.delete('/:id/fotografias/:fotoId', requireUser, asyncRoute(controller.removerFotografia));

module.exports = router;
