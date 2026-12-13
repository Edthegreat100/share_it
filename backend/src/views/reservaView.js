// View: JSON de uma reserva, como a app a recebe.
const { statusToApp } = require('../config/estados');
const { dayOffset } = require('../utils/dates');

// dispositivo: JSON do dispositivo (dispositivoView); today: data de hoje.
// jaAvaliei: true se este utilizador já avaliou o dispositivo desta reserva.
function reservaJson(row, dispositivo, userId, today, jaAvaliei = false) {
  const renter = row.utilizador_id === userId;
  const start = dayOffset(row.data_inicio, today);
  const end = dayOffset(row.data_fim, today);
  return {
    id: row.id,
    dispositivo,
    souArrendatario: renter,
    outraPessoa: renter ? row.dono_nome : row.arrendatario_nome,
    inicioDia: start,
    dias: end - start + 1,
    estado: statusToApp[row.estado] || row.estado,
    codigo: row.token_levantamento,
    codigoDevolucao: row.token_devolucao,
    estadoLevantamento: row.estado_ao_levantar,
    estadoDevolucao: row.estado_ao_devolver,
    jaAvaliei,
    // Só quem alugou avalia o aparelho, depois de a reserva estar concluída.
    podeAvaliar: renter && row.estado === 'concluida' && !jaAvaliei,
  };
}

module.exports = { reservaJson };
