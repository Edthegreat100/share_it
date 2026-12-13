// Funções de datas (sem horas).
function parseDate(value) {
  const [year, month, day] = String(value).slice(0, 10).split('-').map(Number);
  return new Date(year, month - 1, day);
}

function formatDate(date) {
  const month = String(date.getMonth() + 1).padStart(2, '0');
  const day = String(date.getDate()).padStart(2, '0');
  return `${date.getFullYear()}-${month}-${day}`;
}

function todayDate() {
  const now = new Date();
  return new Date(now.getFullYear(), now.getMonth(), now.getDate());
}

function addDays(date, days) {
  const copy = new Date(date);
  copy.setDate(copy.getDate() + days);
  return copy;
}

// Número de dias entre hoje e a data (negativo = passado).
function dayOffset(date, today) {
  return Math.round((parseDate(date) - today) / 86400000);
}

// true se o dia estiver entre start e end (inclusive).
function covers(start, end, day) {
  const from = parseDate(start).getTime();
  const to = parseDate(end).getTime();
  const current = day.getTime();
  return current >= from && current <= to;
}

module.exports = { parseDate, formatDate, todayDate, addDays, dayOffset, covers };
