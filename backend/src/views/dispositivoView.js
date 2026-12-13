// View: JSON de um dispositivo, como a app o recebe.
const { conditionToApp } = require('../config/condicoes');

// Junta marca e modelo sem repetir a marca (ex.: "Apple iPhone 13").
function deviceName(row) {
  const brand = String(row.marca || '').trim();
  const model = String(row.modelo || '').trim();
  if (!brand || brand === '—') return model;
  if (model.toLowerCase().startsWith(brand.toLowerCase())) return model;
  return `${brand} ${model}`;
}

// extra: { distanciaKm, diasOcupados, fotografias, avaliacao } calculados no serviço.
function dispositivoJson(row, extra) {
  return {
    id: row.id,
    nome: deviceName(row),
    marca: row.marca && row.marca !== '—' ? row.marca : '',
    modelo: row.modelo,
    categoria: row.categoria,
    donoId: row.utilizador_id,
    donoNome: row.dono_nome,
    precoDia: Number(row.preco_dia),
    distanciaKm: extra.distanciaKm,
    zona: row.localizacao_aproximada || 'Sem zona',
    estado: conditionToApp(row.estado),
    descricao: row.descricao || 'Sem descrição.',
    donoVerificado: false,
    avaliacao: extra.avaliacao ? Number(extra.avaliacao.media.toFixed(1)) : 0,
    avaliacoes: extra.avaliacao ? extra.avaliacao.total : 0,
    fotografias: (extra.fotografias || []).map((foto) => ({ id: foto.id, url: foto.url })),
    diasOcupados: extra.diasOcupados,
  };
}

module.exports = { deviceName, dispositivoJson };
