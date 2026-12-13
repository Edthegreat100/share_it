// Serviço: códigos para repor a palavra-passe.
// Não há servidor de email: o "envio" é simulado e o código aparece no
// terminal da API. Os códigos ficam em memória e valem 15 minutos.
const crypto = require('crypto');

const VALIDADE_MS = 15 * 60 * 1000;
const codes = new Map(); // email -> { code, expires, tries }

function createCode(email) {
  const code = String(crypto.randomInt(0, 1000000)).padStart(6, '0');
  codes.set(email, { code, expires: Date.now() + VALIDADE_MS, tries: 0 });
  console.log(`[email simulado] Código para repor a palavra-passe de ${email}: ${code}`);
  return code;
}

// true se o código estiver certo e dentro da validade (só pode ser usado uma vez).
function useCode(email, typed) {
  const entry = codes.get(email);
  if (!entry || entry.expires < Date.now()) {
    codes.delete(email);
    return false;
  }
  entry.tries += 1;
  if (entry.tries > 5) {
    codes.delete(email);
    return false;
  }
  if (entry.code !== String(typed || '').trim()) return false;
  codes.delete(email);
  return true;
}

module.exports = { createCode, useCode };
