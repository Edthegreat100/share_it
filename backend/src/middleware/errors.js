// Tratamento de erros comum a todas as rotas.

// Permite usar funções async nas rotas: qualquer erro vai para o errorHandler.
function asyncRoute(handler) {
  return (req, res, next) => {
    Promise.resolve(handler(req, res, next)).catch(next);
  };
}

function errorHandler(error, req, res, next) {
  console.error(error);
  if (res.headersSent) {
    next(error);
    return;
  }
  res.status(500).json({ erro: 'Erro no servidor.' });
}

module.exports = { asyncRoute, errorHandler };
