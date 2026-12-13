const base = 'http://localhost:3000';

async function main() {
  const loginRes = await fetch(`${base}/api/auth/login`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ email: 'charlie.alexandre@gmail.com', palavraPasse: '123456' }),
  });
  const login = await loginRes.json();
  if (!login.token) {
    console.log('LOGIN FAIL', loginRes.status, login);
    process.exit(1);
  }
  console.log('LOGIN', login.utilizador.nome, login.utilizador.email);
  const headers = { Authorization: `Bearer ${login.token}` };

  const categories = await (await fetch(`${base}/api/categorias`, { headers })).json();
  console.log('CATEGORIAS', categories);

  const devices = await (await fetch(`${base}/api/dispositivos`, { headers })).json();
  console.log(
    'DISPOSITIVOS',
    devices.length,
    devices.map((d) => `${d.id}:${d.nome}:${d.categoria}:${d.distanciaKm}km`).join(' | '),
  );

  const reservations = await (await fetch(`${base}/api/reservas`, { headers })).json();
  console.log(
    'RESERVAS',
    reservations.map((r) => `#${r.id} ${r.estado} arrendatario=${r.souArrendatario} ${r.outraPessoa}`).join(' | '),
  );

  const registerRes = await fetch(`${base}/api/auth/registo`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({
      nome: 'Teste API',
      email: 'teste.api.shareit@exemplo.pt',
      palavraPasse: '123456',
      localizacao: 'Lisboa',
    }),
  });
  const registered = await registerRes.json();
  console.log('REGISTO', registerRes.status, registered.utilizador && registered.utilizador.email, registered.erro || '');
  if (!registered.token) process.exit(1);
  const newHeaders = {
    Authorization: `Bearer ${registered.token}`,
    'Content-Type': 'application/json',
  };

  const created = await (
    await fetch(`${base}/api/dispositivos`, {
      method: 'POST',
      headers: newHeaders,
      body: JSON.stringify({
        modelo: 'Coluna de teste',
        categoria: categories[0],
        estado: 'Bom',
        descricao: 'Criado pelo teste da API',
        precoDia: 8,
        localizacao: 'Lisboa',
      }),
    })
  ).json();
  console.log('NOVO APARELHO', created);

  const mine = await (await fetch(`${base}/api/dispositivos`, { headers: newHeaders })).json();
  const mineDevice = mine.find((d) => d.id === created.id);
  console.log('MEU APARELHO', mineDevice && mineDevice.nome, 'ocupados', mineDevice && mineDevice.diasOcupados.length);

  const target = devices.find((d) => d.donoId !== registered.utilizador.id);
  const free = target.diasOcupados.includes(0) ? 10 : 0;
  const reservation = await (
    await fetch(`${base}/api/reservas`, {
      method: 'POST',
      headers: newHeaders,
      body: JSON.stringify({ dispositivoId: target.id, inicioDia: free, dias: 1 }),
    })
  ).json();
  console.log('RESERVA', reservation, 'em', target.nome);

  const deleted = await fetch(`${base}/api/auth/conta`, { method: 'DELETE', headers: newHeaders });
  console.log('APAGAR CONTA', deleted.status, await deleted.json());

  const after = await (await fetch(`${base}/api/dispositivos`, { headers })).json();
  console.log('DISPOSITIVOS DEPOIS', after.length);
}

main().catch((error) => {
  console.error(error);
  process.exit(1);
});
