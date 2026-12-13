// Controller: criar conta, entrar, dados da sessão e apagar conta.
const utilizadorModel = require('../models/utilizadorModel');
const passwordService = require('../services/passwordService');
const recoveryService = require('../services/recoveryService');
const ratingModel = require('../models/ratingModel');
const { signToken } = require('../middleware/auth');
const { utilizadorJson } = require('../views/utilizadorView');

async function registo(req, res) {
  const nome = String(req.body.nome || '').trim();
  const email = String(req.body.email || '').trim().toLowerCase();
  const palavraPasse = String(req.body.palavraPasse || '');
  const localizacao = String(req.body.localizacao || '').trim() || null;
  if (nome.length < 2) {
    res.status(400).json({ erro: 'Introduz o nome (pelo menos 2 letras).' });
    return;
  }
  if (!email.includes('@')) {
    res.status(400).json({ erro: 'Introduz um email válido.' });
    return;
  }
  if (palavraPasse.length < 6) {
    res.status(400).json({ erro: 'A palavra-passe tem pelo menos 6 caracteres.' });
    return;
  }
  const hash = await passwordService.hash(palavraPasse);
  try {
    const id = await utilizadorModel.create({ nome, email, hash, localizacao });
    const user = { id, nome, email, localizacao_aproximada: localizacao };
    res.status(201).json({ token: signToken(id), utilizador: utilizadorJson(user) });
  } catch (error) {
    if (error.code === 'ER_DUP_ENTRY') {
      res.status(409).json({ erro: 'Já existe uma conta com este email.' });
      return;
    }
    throw error;
  }
}

async function login(req, res) {
  const email = String(req.body.email || '').trim().toLowerCase();
  const palavraPasse = String(req.body.palavraPasse || '');
  const user = await utilizadorModel.findByEmail(email);
  if (!user || !(await passwordService.matches(palavraPasse, user.palavra_passe_hash))) {
    res.status(401).json({ erro: 'Email ou palavra-passe incorretos.' });
    return;
  }
  const resumo = await ratingModel.ownerSummary(user.id);
  res.json({ token: signToken(user.id), utilizador: utilizadorJson(user, resumo) });
}

async function eu(req, res) {
  const user = await utilizadorModel.findById(req.userId);
  if (!user) {
    res.status(401).json({ erro: 'Conta não encontrada.' });
    return;
  }
  res.json(utilizadorJson(user, await ratingModel.ownerSummary(user.id)));
}

// PATCH /api/auth/eu: o utilizador altera o nome e a zona.
async function atualizar(req, res) {
  const nome = String(req.body.nome || '').trim();
  const localizacao = String(req.body.localizacao || '').trim() || null;
  if (nome.length < 2 || nome.length > 100) {
    res.status(400).json({ erro: 'Introduz o nome (pelo menos 2 letras).' });
    return;
  }
  if (localizacao && localizacao.length > 100) {
    res.status(400).json({ erro: 'A zona tem no máximo 100 caracteres.' });
    return;
  }
  await utilizadorModel.updateProfile(req.userId, { nome, localizacao });
  const user = await utilizadorModel.findById(req.userId);
  if (!user) {
    res.status(401).json({ erro: 'Conta não encontrada.' });
    return;
  }
  res.json(utilizadorJson(user, await ratingModel.ownerSummary(user.id)));
}

// POST /api/auth/recuperar  { email }
// Responde sempre da mesma forma, para não revelar que emails têm conta.
async function recuperar(req, res) {
  const email = String(req.body.email || '').trim().toLowerCase();
  if (!email.includes('@')) {
    res.status(400).json({ erro: 'Introduz um email válido.' });
    return;
  }
  const user = await utilizadorModel.findByEmail(email);
  if (user) recoveryService.createCode(email);
  res.json({ ok: true });
}

// POST /api/auth/repor  { email, codigo, palavraPasse }
async function repor(req, res) {
  const email = String(req.body.email || '').trim().toLowerCase();
  const palavraPasse = String(req.body.palavraPasse || '');
  if (palavraPasse.length < 6) {
    res.status(400).json({ erro: 'A palavra-passe tem pelo menos 6 caracteres.' });
    return;
  }
  const user = await utilizadorModel.findByEmail(email);
  if (!user || !recoveryService.useCode(email, req.body.codigo)) {
    res.status(400).json({ erro: 'Código inválido ou expirado. Peça um novo código.' });
    return;
  }
  await utilizadorModel.updatePasswordHash(user.id, await passwordService.hash(palavraPasse));
  res.json({ ok: true });
}

async function apagarConta(req, res) {
  await utilizadorModel.deleteWithData(req.userId);
  res.json({ ok: true });
}

module.exports = { registo, login, eu, atualizar, recuperar, repor, apagarConta };
