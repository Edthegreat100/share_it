// Serviço: palavras-passe (bcrypt).
const bcrypt = require('bcryptjs');
const utilizadorModel = require('../models/utilizadorModel');

async function hash(plain) {
  return bcrypt.hash(plain, 10);
}

async function matches(plain, storedHash) {
  if (!storedHash || !String(storedHash).startsWith('$2')) return false;
  try {
    return await bcrypt.compare(plain, storedHash);
  } catch {
    return false;
  }
}

// Hashes dos dados de exemplo que não são bcrypt válidos.
const placeholderHashes = new Set([
  '$2b$10$aB3dE5fG7hI9jK1lM3nO5uQ2rS4tU6vW8xY0zA2bC4dE6fG8hI0jK',
  '$2b$10$bC4eF6gH8iJ0kL2mN4oP6vR3sT5uV7wX9yZ1aB3cD5eF7gH9iJ1kL',
  '$2b$10$cD5fG7hI9jK1lM3nO5pQ7wS4tU6vW8xY0zA2bC4dE6fG8hI0jK2lM',
  '$2b$10$dE6gH8iJ0kL2mN4oP6qR8xT5uV7wX9yZ1aB3cD5eF7gH9iJ1kL3mN',
  '$2b$10$eF7hI9jK1lM3nO5pQ7rS9yU6vW8xY0zA2bC4dE6fG8hI0jK2lM4nO',
  '$2b$10$fG8iJ0kL2mN4oP6qR8sT0zV7wX9yZ1aB3cD5eF7gH9iJ1kL3mN5oP',
]);

// Ao arrancar, troca os hashes inválidos pelo hash de "123456",
// para as contas de exemplo poderem entrar.
async function repairPlaceholderPasswords() {
  const rows = await utilizadorModel.listPasswordHashes();
  let fallback = null;
  for (const row of rows) {
    let usable = false;
    if (
      row.palavra_passe_hash &&
      !placeholderHashes.has(row.palavra_passe_hash) &&
      String(row.palavra_passe_hash).startsWith('$2')
    ) {
      try {
        await bcrypt.compare('x', row.palavra_passe_hash);
        usable = true;
      } catch {
        usable = false;
      }
    }
    if (usable) continue;
    if (!fallback) fallback = await hash('123456');
    await utilizadorModel.updatePasswordHash(row.id, fallback);
    console.log(`Palavra-passe de exemplo definida para o utilizador ${row.id}.`);
  }
}

module.exports = { hash, matches, repairPlaceholderPasswords };
