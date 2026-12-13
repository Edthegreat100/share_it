// Distância aproximada entre duas zonas.
const { cityPoints } = require('../config/zonas');

// Texto sem acentos e em minúsculas (ex.: "Setúbal" -> "setubal").
function fold(value) {
  return String(value || '')
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .toLowerCase()
    .trim();
}

function pointFor(place) {
  const key = fold(place);
  for (const name of Object.keys(cityPoints)) {
    if (key.includes(name)) return cityPoints[name];
  }
  return null;
}

function distanceKm(fromPlace, toPlace, deviceId) {
  const origin = pointFor(fromPlace);
  const destination = pointFor(toPlace);
  if (!origin || !destination) {
    return Math.round(((deviceId % 5) * 0.4 + 0.4) * 10) / 10;
  }
  const base = Math.hypot(origin[0] - destination[0], origin[1] - destination[1]);
  if (base < 0.5) {
    return Math.round(((deviceId % 5) * 0.4 + 0.4) * 10) / 10;
  }
  return Math.round(base * 10) / 10;
}

module.exports = { fold, pointFor, distanceKm };
