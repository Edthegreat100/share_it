// Controller: listar, publicar, editar e remover dispositivos.
const catalogoService = require('../services/catalogoService');
const categoriaModel = require('../models/categoriaModel');
const dispositivoModel = require('../models/dispositivoModel');
const fotografiaModel = require('../models/fotografiaModel');
const ratingModel = require('../models/ratingModel');
const { formatDate } = require('../utils/dates');
const photoService = require('../services/photoService');
const { conditionToDb } = require('../config/condicoes');

async function listar(req, res) {
  const devices = await catalogoService.loadCatalog(req.userId);
  if (!devices) {
    res.status(401).json({ erro: 'Conta não encontrada.' });
    return;
  }
  res.json(devices);
}

// Lê e valida os campos do formulário do anúncio.
// Devolve { erro } ou { dados } prontos para o model.
async function readDeviceForm(body) {
  const marca = String(body.marca || '').trim() || '—';
  const modelo = String(body.modelo || '').trim();
  const categoria = String(body.categoria || '').trim();
  const estado = conditionToDb(body.estado);
  const descricao = String(body.descricao || '').trim() || null;
  const precoDia = Number(body.precoDia);
  const localizacao = String(body.localizacao || '').trim() || null;
  if (marca.length > 40) {
    return { erro: 'A marca tem no máximo 40 caracteres.' };
  }
  if (!modelo || modelo.length > 60) {
    return { erro: 'Indique o modelo (até 60 caracteres).' };
  }
  if (!estado) {
    return { erro: 'Indique o estado do aparelho: Novo, Muito bom, Bom ou Usado.' };
  }
  if (!Number.isFinite(precoDia) || precoDia <= 0 || precoDia > 9999) {
    return { erro: 'Indique um preço válido (número, em euros).' };
  }
  const found = await categoriaModel.findByName(categoria);
  if (!found) {
    return { erro: 'Escolha uma categoria que exista na base de dados.' };
  }
  return {
    dados: { marca, modelo, descricao, estado, precoDia, localizacao, categoriaId: found.id },
  };
}

// Procura o dispositivo e confirma que pertence ao utilizador.
// Responde com o erro e devolve null quando não pode continuar.
async function findOwnDevice(req, res) {
  const id = Number(req.params.id);
  const device = Number.isInteger(id) ? await dispositivoModel.findById(id) : null;
  if (!device) {
    res.status(404).json({ erro: 'Aparelho não encontrado.' });
    return null;
  }
  if (device.utilizador_id !== req.userId) {
    res.status(403).json({ erro: 'Só o dono pode alterar este anúncio.' });
    return null;
  }
  return device;
}

async function criar(req, res) {
  const { erro, dados } = await readDeviceForm(req.body);
  if (erro) {
    res.status(400).json({ erro });
    return;
  }
  const id = await dispositivoModel.createWithAvailability({ ...dados, utilizadorId: req.userId });
  res.status(201).json({ id });
}

async function atualizar(req, res) {
  const device = await findOwnDevice(req, res);
  if (!device) return;
  const { erro, dados } = await readDeviceForm(req.body);
  if (erro) {
    res.status(400).json({ erro });
    return;
  }
  await dispositivoModel.update(device.id, dados);
  res.json({ id: device.id });
}

async function remover(req, res) {
  const device = await findOwnDevice(req, res);
  if (!device) return;
  if ((await dispositivoModel.countOpenReservations(device.id)) > 0) {
    res.status(409).json({
      erro: 'Este aparelho tem reservas por terminar. Conclua-as ou recuse-as antes de o remover.',
    });
    return;
  }
  await dispositivoModel.deleteWithData(device.id);
  res.status(204).end();
}

const MAX_FOTOS = 5;

// POST /api/dispositivos/:id/fotografias  { imagem: base64, extensao: 'jpg' }
async function adicionarFotografia(req, res) {
  const device = await findOwnDevice(req, res);
  if (!device) return;
  const { total, maior } = await fotografiaModel.countForDevice(device.id);
  if (total >= MAX_FOTOS) {
    res.status(409).json({ erro: `Cada anúncio tem no máximo ${MAX_FOTOS} fotografias.` });
    return;
  }
  const saved = await photoService.saveDevicePhoto(device.id, req.body.imagem, req.body.extensao);
  if (saved.erro) {
    res.status(400).json({ erro: saved.erro });
    return;
  }
  const id = await fotografiaModel.create({ url: saved.url, ordem: maior + 1, dispositivoId: device.id });
  res.status(201).json({ id, url: saved.url });
}

// DELETE /api/dispositivos/:id/fotografias/:fotoId
async function removerFotografia(req, res) {
  const device = await findOwnDevice(req, res);
  if (!device) return;
  const photo = await fotografiaModel.findById(Number(req.params.fotoId));
  if (!photo || photo.dispositivo_id !== device.id) {
    res.status(404).json({ erro: 'Fotografia não encontrada.' });
    return;
  }
  await fotografiaModel.remove(photo.id);
  await photoService.deletePhotoFile(photo.url);
  res.status(204).end();
}

// GET /api/dispositivos/:id/avaliacoes: opiniões de quem já alugou.
async function avaliacoes(req, res) {
  const rows = await ratingModel.listForDevice(Number(req.params.id));
  res.json(rows.map((row) => ({
    id: row.id,
    nota: Number(row.nota),
    comentario: row.comentario || '',
    data: row.data instanceof Date ? formatDate(row.data) : String(row.data).slice(0, 10),
    autor: row.autor,
  })));
}

module.exports = {
  listar,
  criar,
  atualizar,
  remover,
  adicionarFotografia,
  removerFotografia,
  avaliacoes,
};
