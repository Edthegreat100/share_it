// Serviço: regras para montar o catálogo de dispositivos e as reservas
// (dias ocupados nos próximos 21 dias e distância ao utilizador).
const utilizadorModel = require('../models/utilizadorModel');
const dispositivoModel = require('../models/dispositivoModel');
const disponibilidadeModel = require('../models/disponibilidadeModel');
const reservaModel = require('../models/reservaModel');
const fotografiaModel = require('../models/fotografiaModel');
const ratingModel = require('../models/ratingModel');
const { dispositivoJson } = require('../views/dispositivoView');
const { reservaJson } = require('../views/reservaView');
const { todayDate, addDays, covers } = require('../utils/dates');
const { distanceKm } = require('../utils/geo');

const DIAS_CALENDARIO = 21;

// Dias (a contar de hoje) em que o dispositivo não pode ser reservado:
// fora das janelas de disponibilidade ou já reservado.
function busyDaysFor(windows, reservations, today) {
  const busyDays = [];
  for (let offset = 0; offset < DIAS_CALENDARIO; offset += 1) {
    const day = addDays(today, offset);
    const open =
      windows.length === 0 ||
      windows.some((item) => covers(item.data_inicio, item.data_fim, day));
    const taken = reservations.some((item) => covers(item.data_inicio, item.data_fim, day));
    if (!open || taken) busyDays.push(offset);
  }
  return busyDays;
}

// Lista de dispositivos vista pelo utilizador (null se a conta não existir).
async function loadCatalog(userId) {
  const me = await utilizadorModel.findById(userId);
  if (!me) return null;

  const devices = await dispositivoModel.listAll();
  const windows = await disponibilidadeModel.listAll();
  const reservations = await reservaModel.listActive();
  const photos = await fotografiaModel.listAll();
  const ratings = await ratingModel.deviceSummaries();

  const today = todayDate();
  return devices.map((row) => {
    const own = row.utilizador_id === userId;
    return dispositivoJson(row, {
      distanciaKm: own
        ? 0
        : distanceKm(me.localizacao_aproximada, row.localizacao_aproximada, row.id),
      diasOcupados: busyDaysFor(
        windows.filter((item) => item.dispositivo_id === row.id),
        reservations.filter((item) => item.dispositivo_id === row.id),
        today,
      ),
      fotografias: photos.filter((item) => item.dispositivo_id === row.id),
      avaliacao: ratings.get(row.id),
    });
  });
}

// Reservas do utilizador, com o dispositivo de cada uma.
async function loadReservations(userId) {
  const catalog = await loadCatalog(userId);
  if (!catalog) return null;
  const byDevice = new Map(catalog.map((device) => [device.id, device]));
  const rows = await reservaModel.listForUser(userId);
  const rated = await ratingModel.devicesRatedBy(userId);
  const today = todayDate();
  return rows
    .filter((row) => byDevice.has(row.dispositivo_id))
    .map((row) => reservaJson(row, byDevice.get(row.dispositivo_id), userId, today, rated.has(row.dispositivo_id)));
}

module.exports = { DIAS_CALENDARIO, loadCatalog, loadReservations };
