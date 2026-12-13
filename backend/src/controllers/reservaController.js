// Controller: pedidos de reserva e o seu ciclo de vida
// (pendente -> confirmada -> em_curso -> concluida, ou cancelada / recusada).
const crypto = require('crypto');
const catalogoService = require('../services/catalogoService');
const dispositivoModel = require('../models/dispositivoModel');
const reservaModel = require('../models/reservaModel');
const ratingModel = require('../models/ratingModel');
const { todayDate, addDays, formatDate } = require('../utils/dates');

async function listar(req, res) {
  const reservations = await catalogoService.loadReservations(req.userId);
  if (!reservations) {
    res.status(401).json({ erro: 'Conta não encontrada.' });
    return;
  }
  res.json(reservations);
}

async function criar(req, res) {
  const deviceId = Number(req.body.dispositivoId);
  const startDay = Number(req.body.inicioDia);
  const days = Number(req.body.dias);
  if (!Number.isInteger(deviceId) || !Number.isInteger(startDay) || !Number.isInteger(days)) {
    res.status(400).json({ erro: 'Datas da reserva inválidas.' });
    return;
  }
  if (startDay < 0 || days < 1 || startDay + days > catalogoService.DIAS_CALENDARIO) {
    res.status(400).json({ erro: 'Escolha um período entre hoje e os próximos 21 dias.' });
    return;
  }
  const device = await dispositivoModel.findById(deviceId);
  if (!device) {
    res.status(404).json({ erro: 'Aparelho não encontrado.' });
    return;
  }
  if (device.utilizador_id === req.userId) {
    res.status(400).json({ erro: 'Não pode reservar um aparelho seu.' });
    return;
  }
  const catalog = await catalogoService.loadCatalog(req.userId);
  const listed = catalog.find((item) => item.id === deviceId);
  if (!listed) {
    res.status(404).json({ erro: 'Aparelho não encontrado.' });
    return;
  }
  for (let offset = startDay; offset < startDay + days; offset += 1) {
    if (listed.diasOcupados.includes(offset)) {
      res.status(409).json({ erro: 'Há dias ocupados nesse intervalo. Escolha outras datas.' });
      return;
    }
  }
  const today = todayDate();
  const id = await reservaModel.create({
    precoTotal: Number(device.preco_dia) * days,
    dataInicio: formatDate(addDays(today, startDay)),
    dataFim: formatDate(addDays(today, startDay + days - 1)),
    tokenLevantamento: crypto.randomBytes(16).toString('hex'),
    tokenDevolucao: crypto.randomBytes(16).toString('hex'),
    utilizadorId: req.userId,
    dispositivoId: deviceId,
  });
  res.status(201).json({ id });
}

// Carrega a reserva e diz se o utilizador é o arrendatário ou o dono.
// Se não puder continuar, responde logo e devolve null.
async function loadOwnedReservation(req, res) {
  const row = await reservaModel.findWithOwner(Number(req.params.id));
  if (!row) {
    res.status(404).json({ erro: 'Reserva não encontrada.' });
    return null;
  }
  const isRenter = row.utilizador_id === req.userId;
  const isOwner = row.dono_id === req.userId;
  if (!isRenter && !isOwner) {
    res.status(403).json({ erro: 'Esta reserva não é sua.' });
    return null;
  }
  return { row, isRenter, isOwner };
}

function codesMatch(expected, typed) {
  return String(expected).toUpperCase() === String(typed || '').trim().toUpperCase();
}

// Valida o estado do aparelho escrito pelo dono; responde 400 se faltar.
function readCondition(req, res) {
  const condition = String(req.body.estado || '').trim();
  if (!condition || condition.length > 255) {
    res.status(400).json({ erro: 'Registe o estado do aparelho.' });
    return null;
  }
  return condition;
}

async function cancelar(req, res) {
  const found = await loadOwnedReservation(req, res);
  if (!found) return;
  if (!found.isRenter || found.row.estado !== 'pendente') {
    res.status(409).json({ erro: 'Só pode cancelar um pedido seu que ainda esteja pendente.' });
    return;
  }
  await reservaModel.updateState(found.row.id, 'cancelada');
  res.json({ ok: true });
}

async function aceitar(req, res) {
  const found = await loadOwnedReservation(req, res);
  if (!found) return;
  if (!found.isOwner || found.row.estado !== 'pendente') {
    res.status(409).json({ erro: 'Só o proprietário pode aceitar um pedido pendente.' });
    return;
  }
  await reservaModel.updateState(found.row.id, 'confirmada');
  res.json({ ok: true });
}

async function recusar(req, res) {
  const found = await loadOwnedReservation(req, res);
  if (!found) return;
  if (!found.isOwner || found.row.estado !== 'pendente') {
    res.status(409).json({ erro: 'Só o proprietário pode recusar um pedido pendente.' });
    return;
  }
  await reservaModel.updateState(found.row.id, 'recusada');
  res.json({ ok: true });
}

async function levantamento(req, res) {
  const found = await loadOwnedReservation(req, res);
  if (!found) return;
  if (!found.isOwner || found.row.estado !== 'confirmada') {
    res.status(409).json({ erro: 'A entrega só pode ser confirmada numa reserva aceite.' });
    return;
  }
  if (!codesMatch(found.row.token_levantamento, req.body.codigo)) {
    res.status(400).json({ erro: 'Código inválido. Confirme com o arrendatário.' });
    return;
  }
  const condition = readCondition(req, res);
  if (!condition) return;
  await reservaModel.confirmPickup(found.row.id, condition);
  res.json({ ok: true });
}

async function devolucao(req, res) {
  const found = await loadOwnedReservation(req, res);
  if (!found) return;
  if (!found.isOwner || found.row.estado !== 'em_curso') {
    res.status(409).json({ erro: 'A devolução só pode ser confirmada numa reserva a decorrer.' });
    return;
  }
  if (!codesMatch(found.row.token_devolucao, req.body.codigo)) {
    res.status(400).json({ erro: 'Código inválido. Confirme com o arrendatário.' });
    return;
  }
  const condition = readCondition(req, res);
  if (!condition) return;
  await reservaModel.confirmReturn(found.row.id, condition);
  res.json({ ok: true });
}

// POST /api/reservas/:id/avaliacao  { nota: 1..5, comentario }
// Quem alugou avalia o dispositivo (tabela rating), uma vez, depois de concluída.
async function avaliar(req, res) {
  const found = await loadOwnedReservation(req, res);
  if (!found) return;
  if (!found.isRenter) {
    res.status(403).json({ erro: 'Só quem alugou pode avaliar o aparelho.' });
    return;
  }
  if (found.row.estado !== 'concluida') {
    res.status(409).json({ erro: 'Só pode avaliar depois de a reserva estar concluída.' });
    return;
  }
  const nota = Number(req.body.nota);
  if (!Number.isInteger(nota) || nota < 1 || nota > 5) {
    res.status(400).json({ erro: 'Escolha uma nota de 1 a 5 estrelas.' });
    return;
  }
  const comentario = String(req.body.comentario || '').trim() || null;
  if (comentario && comentario.length > 255) {
    res.status(400).json({ erro: 'O comentário tem no máximo 255 caracteres.' });
    return;
  }
  const rated = await ratingModel.devicesRatedBy(req.userId);
  if (rated.has(found.row.dispositivo_id)) {
    res.status(409).json({ erro: 'Já avaliou este aparelho.' });
    return;
  }
  const id = await ratingModel.create({
    nota,
    comentario,
    utilizadorId: req.userId,
    dispositivoId: found.row.dispositivo_id,
  });
  res.status(201).json({ id });
}

module.exports = { listar, criar, cancelar, aceitar, recusar, levantamento, devolucao, avaliar };
