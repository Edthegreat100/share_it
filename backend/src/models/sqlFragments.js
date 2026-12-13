// Pedaços de SQL usados em vários models.
//
// O estado atual de uma reserva é o último registo da tabela reservaestado
// (histórico). A condição atual de um dispositivo é o último registo de
// dispcondicao. Usam-se como subconsultas: r = reserva, d = dispositivo.

const ESTADO_ATUAL = `COALESCE((
  SELECT e.est_nome
  FROM reservaestado ree
  JOIN estado e ON e.est_id = ree.ree_est_id
  WHERE ree.ree_res_id = r.res_id
  ORDER BY ree.ree_datahora DESC, ree.ree_id DESC
  LIMIT 1
), 'pendente')`;

const CONDICAO_ATUAL = `(
  SELECT con.con_nome
  FROM dispcondicao dco
  JOIN condicao con ON con.con_id = dco.dco_con_id
  WHERE dco.dco_dis_id = d.dis_id
  ORDER BY dco.dco_data DESC, dco.dco_id DESC
  LIMIT 1
)`;

module.exports = { ESTADO_ATUAL, CONDICAO_ATUAL };
