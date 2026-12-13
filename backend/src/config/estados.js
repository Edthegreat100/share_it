// Estado da reserva na base de dados -> texto mostrado na app.
const statusToApp = {
  pendente: 'Pendente',
  confirmada: 'Confirmada',
  em_curso: 'A decorrer',
  concluida: 'Concluída',
  cancelada: 'Cancelada',
  recusada: 'Recusada',
};

module.exports = { statusToApp };
