// Controller: lista de categorias.
const categoriaModel = require('../models/categoriaModel');

async function listar(req, res) {
  res.json(await categoriaModel.listNames());
}

module.exports = { listar };
