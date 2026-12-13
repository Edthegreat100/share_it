// Serviço: guardar as fotografias enviadas pela app na pasta backend/uploads.
const crypto = require('crypto');
const fs = require('fs/promises');
const path = require('path');

const UPLOADS_DIR = path.join(__dirname, '..', '..', 'uploads');
const MAX_BYTES = 5 * 1024 * 1024;
const EXTENSOES = { jpg: 'jpg', jpeg: 'jpg', png: 'png', webp: 'webp' };

// Grava a imagem (base64) e devolve o url público, ex.: /uploads/dispositivos/7_ab12.jpg
// Devolve { erro } se a imagem não for válida.
async function saveDevicePhoto(deviceId, base64, extension) {
  const ext = EXTENSOES[String(extension || 'jpg').toLowerCase()];
  if (!ext) return { erro: 'Formato de imagem não suportado (use JPG, PNG ou WEBP).' };
  const clean = String(base64 || '').replace(/^data:image\/\w+;base64,/, '');
  const buffer = Buffer.from(clean, 'base64');
  if (buffer.length === 0) return { erro: 'Imagem vazia.' };
  if (buffer.length > MAX_BYTES) return { erro: 'A imagem tem mais de 5 MB.' };
  const folder = path.join(UPLOADS_DIR, 'dispositivos');
  await fs.mkdir(folder, { recursive: true });
  const name = `${deviceId}_${crypto.randomBytes(6).toString('hex')}.${ext}`;
  await fs.writeFile(path.join(folder, name), buffer);
  return { url: `/uploads/dispositivos/${name}` };
}

// Apaga o ficheiro (se existir). Os urls de exemplo do populate não têm ficheiro.
async function deletePhotoFile(url) {
  if (!String(url).startsWith('/uploads/')) return;
  const file = path.join(UPLOADS_DIR, String(url).slice('/uploads/'.length));
  try {
    await fs.unlink(file);
  } catch {
    // Já não existia.
  }
}

module.exports = { UPLOADS_DIR, saveDevicePhoto, deletePhotoFile };
