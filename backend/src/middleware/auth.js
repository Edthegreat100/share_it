// Autenticação com JWT: o token vem no cabeçalho Authorization: Bearer <token>.
const jwt = require('jsonwebtoken');

function secret() {
  return process.env.JWT_SECRET || 'share-it-local-dev';
}

function signToken(userId) {
  return jwt.sign({ sub: userId }, secret(), { expiresIn: '7d' });
}

function requireUser(req, res, next) {
  const header = req.headers.authorization || '';
  const token = header.startsWith('Bearer ') ? header.slice(7) : '';
  if (!token) {
    res.status(401).json({ erro: 'Inicie sessão.' });
    return;
  }
  try {
    const payload = jwt.verify(token, secret());
    req.userId = Number(payload.sub);
    next();
  } catch {
    res.status(401).json({ erro: 'Sessão expirada. Entre novamente.' });
  }
}

module.exports = { signToken, requireUser };
