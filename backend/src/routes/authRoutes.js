// Rotas /api/auth
const express = require('express');
const controller = require('../controllers/authController');
const { requireUser } = require('../middleware/auth');
const { asyncRoute } = require('../middleware/errors');

const router = express.Router();

router.post('/registo', asyncRoute(controller.registo));
router.post('/login', asyncRoute(controller.login));
router.post('/recuperar', asyncRoute(controller.recuperar));
router.post('/repor', asyncRoute(controller.repor));
router.get('/eu', requireUser, asyncRoute(controller.eu));
router.patch('/eu', requireUser, asyncRoute(controller.atualizar));
router.delete('/conta', requireUser, asyncRoute(controller.apagarConta));

module.exports = router;
