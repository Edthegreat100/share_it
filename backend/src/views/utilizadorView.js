// View: JSON de um utilizador (nunca inclui a palavra-passe).
// resumo: { media, total } das avaliações dos dispositivos deste utilizador (opcional).
function utilizadorJson(row, resumo) {
  return {
    id: row.id,
    nome: row.nome,
    email: row.email,
    localizacao: row.localizacao_aproximada,
    avaliacao: resumo && resumo.total ? Number(resumo.media.toFixed(1)) : 0,
    avaliacoes: resumo ? resumo.total : 0,
  };
}

module.exports = { utilizadorJson };
