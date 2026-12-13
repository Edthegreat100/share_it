// Estado declarado de um aparelho: valores da coluna dispositivo.estado
// (enum na base de dados) e o texto mostrado na app.
const condicoes = {
  novo: 'Novo',
  'muito bom': 'Muito bom',
  bom: 'Bom',
  usado: 'Usado',
};

// "Muito bom" -> "muito bom"; devolve null se não for um estado válido.
function conditionToDb(label) {
  const value = String(label || '').trim().toLowerCase();
  return Object.prototype.hasOwnProperty.call(condicoes, value) ? value : null;
}

function conditionToApp(value) {
  return condicoes[value] || value || '';
}

module.exports = { condicoes, conditionToDb, conditionToApp };
