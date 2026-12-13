# Share IT — Aplicação final

Projeto Mobile (multidisciplinar) · Licenciatura em Engenharia Informática · Universidade Europeia · IADE · 2026/27

## Grupo 07

- Augusto Mendes (20252082)
- Bernardo Bravo (20251740)
- Denzel Antunes (20251702)
- Guilherme Rodrigues (20251680)

## Documentação

Todos os documentos estão na pasta [`Documentos/`](Documentos/).

| Documento | Ficheiro |
|---|---|
| **Relatório final (3.ª entrega)** | [`g07-relatorio-final.pdf`](Documentos/g07-relatorio-final.pdf) · [markdown](Documentos/g07-relatorio-final.md) · [Word](Documentos/g07-relatorio-final.docx) |
| Relatório intermédio (2.ª entrega) | [`g07-relatorio-intermedio.pdf`](Documentos/g07-relatorio-intermedio.pdf) · [markdown](Documentos/g07-relatorio-intermedio.md) |
| Proposta inicial (1.ª entrega) | [`g07-proposta-v1.pdf`](Documentos/g07-proposta-v1.pdf) · [markdown](Documentos/g07-proposta-v1.md) |
| Manual do utilizador | [`Manual_do_Utilizador.md`](Documentos/Manual_do_Utilizador.md) |
| Documentação da API REST | [`API_REST.md`](Documentos/API_REST.md) |
| Relatório de Bases de Dados (versão final) | [`Relatorio_BD_g07.pdf`](Documentos/Relatorio_BD_g07.pdf) |
| Dicionário de Dados (modelo ER) | [`Dicionario_de_Dados.md`](Documentos/Dicionario_de_Dados.md) |
| Guia de Dados (BD exemplo) | [`Guia_de_Dados.md`](Documentos/Guia_de_Dados.md) |
| Diagrama de classes | [`Diagrama_de_Classes.md`](Documentos/Diagrama_de_Classes.md) |
| Personas e guiões de teste | [`Personas_e_Guioes.md`](Documentos/Personas_e_Guioes.md) |
| Casos de utilização (UC1 a UC5) | [`Casos_de_Utilizacao.md`](Documentos/Casos_de_Utilizacao.md) |
| Relatório UX da Fase 1 e Mobile Style Guide | [`Share_IT_Fase1_Relatorio_UX_g07.pdf`](Documentos/Share_IT_Fase1_Relatorio_UX_g07.pdf) · [`mobile_style_guide_final.pdf`](Documentos/mobile_style_guide_final.pdf) |
| Relatório UX da Fase 2 (design de interface e testes de usabilidade) | [`Share_IT_Relatorio_UX_Fase2_g07.pdf`](Documentos/Share_IT_Relatorio_UX_Fase2_g07.pdf) |
| Poster da aplicação | [`poster_share_it.pdf`](Share_IT/05_Artefactos/poster_share_it.pdf) |
| Ficheiros da base de dados | [`database/`](database/) — `create.sql`, `populate.sql` e `queries.sql` (dados e pesquisas do Relatório de BD) |
| Memória e arquivo documental | [`Share_IT/`](Share_IT/) |

## Tema

O Share IT é uma aplicação de aluguer de aparelhos eletrónicos entre pessoas (smartphones, portáteis, câmaras, drones, consolas, tablets, colunas e projetores).
Quem precisa de um aparelho por poucos dias encontra-o perto de si e reserva por calendário. Quem tem aparelhos parados publica-os.
A entrega e a devolução são confirmadas com QR Code e o estado do aparelho fica registado.

Os ecrãs seguem o Relatório UX da Fase 1: UC1 (alugar), UC2 (publicar) e UC3 (entregar e devolver).

## Ecrãs disponíveis

**Entrada (rotas nomeadas)**
- **Boas-vindas** (`/`): criar conta ou entrar.
- **Iniciar sessão** (`/login`): os dados de exemplo já estão preenchidos.
- **Criar conta** (`/registo`): com consentimento RGPD obrigatório.

**BottomNavigationBar com 4 separadores** (`/inicio`)
- **Explorar**: pesquisa, filtros por categoria e distância, número de resultados, vista em lista, em grelha ou em mapa (OpenStreetMap, com um marcador de preço por aparelho na sua zona). Coração para guardar nos favoritos. Puxar para baixo atualiza. Os filtros e a vista ficam guardados para a próxima vez.
- **Os meus aparelhos**: os aparelhos do utilizador (Disponível / Reservado), os rascunhos guardados e o botão «Adicionar aparelho».
- **Reservas**: «Os meus pedidos» e «Recebidos» (com o número de pedidos por responder).
- **Perfil**: dados do utilizador, favoritos, editar perfil, notificações (guardadas no telemóvel), privacidade e dados, ajuda, terminar sessão e apagar conta.

**Entrada**
- **Recuperar palavra-passe**: pedir o código de 6 números e escolher a nova palavra-passe.

**Ecrãs abertos com Navigator.push**
- **Detalhe e calendário** (A2): fotografias (deslizar), avaliação média, dono, descrição, opiniões, calendário (livre / ocupado / selecionado / hoje) e barra fixa com o preço total.
- **Confirmar pedido**: resumo e envio («A enviar...» → «Pedido enviado»).
- **Detalhe da reserva**: estado, o que fazer a seguir e ações de cada papel.
- **Levantamento / Devolução** (A4): o arrendatário mostra o QR Code (gerado com o código da reserva) e o código manual.
- **Confirmar entrega / devolução** (proprietário): ler o QR Code com a câmara ou escrever o código, e registar o estado.
- **Avaliar aparelho**: 1 a 5 estrelas e comentário, depois de a reserva estar concluída.
- **Adicionar aparelho**: formulário com marca, modelo, estado, até 5 fotografias (galeria ou câmara), validação, preço sugerido e botão «Rascunho» (guarda no telemóvel).
- **Editar / remover anúncio** (dono): o mesmo formulário, já preenchido; remover pede confirmação.
- **Rascunhos**: lista dos rascunhos no SQLite; tocar continua o anúncio, o caixote apaga.
- **Favoritos**: grelha com os aparelhos guardados.
- **Editar perfil**: nome e zona (a zona muda as distâncias); «Usar a minha localização» escolhe a zona mais próxima pelo GPS.
- **Privacidade e dados**: o que fica no servidor e no telemóvel, e botão para apagar os dados do telemóvel.
- **Ajuda**: perguntas frequentes.

## Fluxos para testar

Com a base de exemplo (`database/populate.sql`), que tem os dados do Relatório de Bases de Dados: 7 utilizadores, 5 categorias, 11 aparelhos e 23 reservas entre setembro e dezembro de 2026 (ver o [Guia de Dados](Documentos/Guia_de_Dados.md)). Todas as contas usam a palavra-passe `123456`.

| Persona | Conta |
|---|---|
| Lukati (aluga) | `ana.lukati@outlook.pt` |
| Miguel (dono da PlayStation 5) | `bruno.baya@gmail.com` |
| Rui (desconfiado) | `alvaro.bravo@sapo.pt` |
| Conta com mais histórico (11 reservas) | `charlie.alexandre@gmail.com` |

Os aparelhos estão disponíveis até **31 de dezembro de 2026**. Depois disso o calendário aparece todo ocupado; para testar mais tarde, corram no MySQL Workbench `update disponibilidade set dsp_data_fim = '2027-12-31';`.

Os fluxos 1, 3, 4 e 5 seguem a mesma reserva da PlayStation 5.

1. **Alugar** (Lukati): Explorar → Gaming → Sony PlayStation 5 → tocar no primeiro e no último dia de um fim de semana livre → Pedir reserva → Confirmar pedido → Concluir.
2. **Publicar** (Miguel): Aparelhos → Adicionar aparelho → preencher e juntar uma fotografia → Publicar.
3. **Responder** (Miguel): Reservas → Recebidos → PlayStation 5 (Ana Lukati) → Aceitar pedido. O Lukati puxa a lista para baixo e vê «Confirmada».
4. **Entregar e devolver** (Lukati + Miguel): o Lukati abre a reserva → Mostrar código de levantamento; o Miguel → Ler código e confirmar entrega → aponta a câmara ao QR Code (ou escreve o código) → escolhe o estado → Confirmar. No fim, o Lukati toca em Devolver e o Miguel confirma a devolução da mesma forma.
5. **Avaliar** (Lukati): a reserva concluída → Avaliar aparelho → 4 estrelas → Enviar. A opinião aparece no detalhe da PlayStation 5.
6. **Consultar e cancelar** (Rui): Explorar → Fotografia → Canon EOS R50 → escolher 4 dias livres → Pedir reserva → Confirmar pedido; depois Reservas → Os meus pedidos → Cancelar pedido.
7. **Favoritos** (Lukati): tocar no coração da PlayStation 5 → Perfil → Favoritos. Fechar a app por completo e voltar a abrir: o favorito continua lá.
8. **Rascunho** (Miguel): Adicionar aparelho → escrever só o modelo → Rascunho → voltar. Aparece «1 rascunho».
9. **Editar e remover** (Miguel): um aparelho seu → Editar anúncio → mudar o estado e o preço → Guardar alterações. Remover anúncio só funciona sem reservas por terminar.
10. **Recuperar a palavra-passe** (Rui): Iniciar sessão → Esqueci-me da palavra-passe → `alvaro.bravo@sapo.pt` → o código aparece no terminal da API → escrever o código e a nova palavra-passe.

Os guiões completos estão em [`Documentos/Personas_e_Guioes.md`](Documentos/Personas_e_Guioes.md).

## Estilo visual (Mobile Style Guide)

O aspeto segue o style guide da Fase 1 de Interfaces e Usabilidade:

- **Cores**: primária #4338CA (pressionado #312E81, destaque #E0E7FF), texto #111827, neutro #6B7280, fundo #F3F4F6, sucesso, aviso e erro.
- **Tipografia**: Roboto. Título 24, secções 20, cartões 16 bold, corpo 16, legendas 12.
- **Componentes**: botão principal, secundário (contorno) e perigoso (vermelho), com os estados pressionado, desativado e «A enviar». Campos com a etiqueta por cima e erro a vermelho. Chips de filtro, cartão de aparelho, estados da reserva com ícone e texto, barra inferior com 4 destinos e diálogos de confirmação.
- **Layout**: margens de 16 dp, espaços múltiplos de 4, cantos de 8 (imagens), 12 (botões e campos) e 16 (cartões). Botão principal fixo em baixo e alvos de toque de 48 dp.

As cores e formas estão definidas uma só vez em `lib/theme/`.

## Funcionalidades

Os ecrãs falam com uma API Node.js (`backend/`), que lê e escreve na base MySQL `share_it` (MySQL Workbench, `localhost:3306`).

- Sessão: criar conta, entrar, editar perfil e apagar conta.
- Aparelhos, categorias, disponibilidade e reservas vêm das tabelas `utilizador`, `categoria`, `dispositivo`, `disponibilidade` e `reserva`.
- **Base de dados:** segue o `create.sql` do grupo (colunas com prefixo, histórico do estado da reserva em `reservaestado`, histórico da condição em `dispcondicao`, avaliações em `rating`). Ao arrancar, a API acrescenta às tabelas `estado` e `condicao` os nomes que faltarem.
- **Fotografias:** enviadas em base64 e guardadas em `backend/uploads/` (no máximo 5 por anúncio).
- **QR Code:** desenhado com `qr_flutter` a partir do código da reserva e lido com a câmara (`mobile_scanner`). Na web sem câmara e no Windows, escreve-se o código.
- **Localização:** `geolocator` centra o mapa e sugere a zona no perfil. A posição **não** é enviada ao servidor: as distâncias continuam a ser calculadas pela zona aproximada (RGPD).
- **Recuperar a palavra-passe:** não há servidor de email; o código aparece no terminal da API (`[email simulado] ...`).

### Dados guardados no telemóvel (Aula 08)

| O quê | Onde | Porquê |
|---|---|---|
| Email lembrado, notificações, filtros e vista do Explorar | `shared_preferences` | poucos valores simples (chave/valor) |
| Favoritos e rascunhos de anúncios | SQLite (`sqflite`), ficheiro `share_it.db` | registos com CRUD (inserir, ler, atualizar, apagar) |

- A palavra-passe e o token **não** são guardados no telemóvel; por isso é preciso entrar sempre que a app abre.
- Cada linha do SQLite tem o id do utilizador: cada conta vê só os seus favoritos e rascunhos.
- O SQLite só funciona em Android, iOS e macOS. Na web e no Windows, os favoritos e rascunhos mostram «Só na app do telemóvel»; o resto da app funciona.
- Para testar a persistência: fechar a app por completo (não basta o hot reload) e voltar a abrir.

### Endpoints da API

Documentação completa em [`Documentos/API_REST.md`](Documentos/API_REST.md).

| Método | Endereço | Para quê |
|---|---|---|
| POST | `/api/auth/registo` · `/api/auth/login` | criar conta · entrar |
| GET / PATCH | `/api/auth/eu` | ver · alterar nome e zona |
| POST | `/api/auth/recuperar` · `/api/auth/repor` | pedir código · repor a palavra-passe |
| DELETE | `/api/auth/conta` | apagar a conta |
| GET | `/api/categorias` | categorias |
| GET / POST | `/api/dispositivos` | catálogo · publicar |
| PATCH / DELETE | `/api/dispositivos/:id` | editar · remover (só o dono; 409 se houver reservas por terminar) |
| GET | `/api/dispositivos/:id/avaliacoes` | opiniões de quem alugou |
| POST / DELETE | `/api/dispositivos/:id/fotografias[/:fotoId]` | enviar · apagar fotografia |
| GET / POST | `/api/reservas` | as minhas reservas · pedir reserva |
| POST | `/api/reservas/:id/cancelar` · `aceitar` · `recusar` · `levantamento` · `devolucao` | ciclo da reserva |
| POST | `/api/reservas/:id/avaliacao` | avaliar o aparelho |

## Como executar

### Requisitos
- MySQL 5.7 ou 8 (com o MySQL Workbench), Node.js (LTS) e Flutter.

### Passos

Primeiro, a base de dados (MySQL Workbench), por esta ordem:

1. `database/create.sql`
2. `database/populate.sql`

O `database/queries.sql` tem as 20 pesquisas do Relatório de BD (não é preciso para a app funcionar).

Num terminal, a API:

```bash
cd backend
npm install
npm start
```

Na primeira vez, copie `backend/.env.example` para `backend/.env` e ponha a palavra-passe do seu MySQL em `DB_PASSWORD` (o `.env` não vai para o Git). A base tem de ser `share_it`, com o MySQL a correr.

Noutro terminal, a app:

```bash
flutter pub get
flutter run
```

No emulador Android a app usa `http://10.0.2.2:3000`. No Windows e na web usa `http://localhost:3000`.

**No telemóvel Android, por cabo USB** (a forma mais simples, não precisa de Wi-Fi nem de IP):

1. No telemóvel, ative as **Opções de programador** (toque 7 vezes em «Número de compilação», em Definições › Acerca do telefone) e ligue a **Depuração USB**.
2. Ligue o telemóvel ao computador por cabo e aceite «Permitir depuração USB». O comando `flutter devices` deve mostrar o telemóvel.
3. **Terminal 1** — a API (fica a correr):

   ```bash
   cd backend
   npm start
   ```

4. **Terminal 2** — reencaminhar a porta 3000 do telemóvel para o computador e arrancar a app:

   ```bash
   adb reverse tcp:3000 tcp:3000
   flutter run --dart-define=API_BASE=http://localhost:3000
   ```

   Com o `adb reverse`, o `localhost:3000` do telemóvel é a API do computador. Se desligar o cabo, volte a correr o `adb reverse` antes de abrir a app. (Se o comando `adb` não for reconhecido, está na pasta `platform-tools` do Android SDK.)

**No telemóvel, por Wi-Fi** (sem cabo): ligue o telemóvel e o computador à mesma rede Wi-Fi, veja o IP do computador (`ipconfig`) e arranque a app com esse endereço, sem mudar o código:

```bash
flutter run --dart-define=API_BASE=http://192.168.1.20:3000
```

Em redes de universidades (por exemplo, eduroam) os aparelhos costumam não se ver uns aos outros: use o cabo ou o hotspot do telemóvel. Se a app mostrar «Não foi possível ligar ao servidor Node.js em http://10.0.2.2:3000», foi arrancada sem o `--dart-define` (esse endereço só serve para o emulador).

A câmara (QR Code e fotografias) e o GPS pedem autorização na primeira vez.

As contas de exemplo entram com a palavra-passe `123456`. Uma conta criada na app usa a palavra-passe escolhida no registo.

## Organização do código (MVC)

### App (Flutter)

```
lib/
├── main.dart              ponto de entrada
├── app.dart               MaterialApp, rotas nomeadas e criação dos controladores
├── app_scope.dart         dá acesso aos controladores a partir dos ecrãs
├── models/                Model: classes de dados (aparelho, reserva, utilizador,
│                          favorito e rascunho, com fromMap/toMap para o SQLite)
├── screens/  widgets/     View: ecrãs e componentes reutilizáveis
├── controllers/           Controller: estado e ações (ChangeNotifier)
│   ├── auth_controller.dart         entrar, criar conta, editar perfil, sair, apagar conta
│   ├── device_controller.dart       aparelhos, filtros, publicar, editar e remover
│   ├── reservation_controller.dart  reservas, aceitar, recusar, entregar, devolver
│   ├── favorites_controller.dart    favoritos (SQLite)
│   ├── draft_controller.dart        rascunhos (SQLite)
│   ├── settings_controller.dart     preferências (shared_preferences)
│   └── location_controller.dart     localização (GPS)
├── data/                  acesso aos dados: API (ApiClient), SQLite (LocalDatabase),
│                          preferências (PreferencesStore), sessão e opções dos formulários
└── theme/                 cores, tipografia e tema do style guide
```

Os ecrãs só falam com os controladores; só os controladores usam o `ApiClient`, a `LocalDatabase` e a `PreferencesStore`. Os ecrãs que mostram dados do controlador usam `addListener` + `setState()` (aula 13-14).

### API (Node.js)

```
backend/src/
├── index.js               ponto de entrada: lê o .env, liga ao MySQL e arranca o servidor
├── app.js                 configuração do Express
├── config/                ligação ao MySQL, estados das reservas e zonas
├── routes/                Rotas: endereços da API (/api/auth, /api/dispositivos, ...)
├── controllers/           Controller: recebe o pedido, valida e responde
├── models/                Model: consultas SQL (uma por tabela; sqlFragments.js tem
│                          as subconsultas do estado e da condição atuais)
├── views/                 View: formato JSON enviado à app
├── services/              regras partilhadas (catálogo e dias ocupados, palavras-passe,
│                          fotografias, códigos de recuperação)
├── middleware/            login com JWT e tratamento de erros
└── utils/                 datas e distâncias
```

Um pedido segue sempre o mesmo caminho: **rota → controller → model (SQL) → view (JSON)**.
