# Documentação da API REST (versão final)

Formato baseado em [Documenting your API (Bocoup)](https://bocoup.com/blog/documenting-your-api).

* **Endereço base:** `http://localhost:3000` (no emulador Android: `http://10.0.2.2:3000`; num telemóvel: o IP do computador, ex.: `http://192.168.1.20:3000`)
* **Formato:** JSON (`Content-Type: application/json`)
* **Sessão:** depois do login, a app envia o token no cabeçalho `Authorization: Bearer <token>` (válido 7 dias). Todos os endpoints menos `saude`, `registo`, `login`, `recuperar` e `repor` precisam de sessão; sem ela respondem `401 { "erro": "Inicie sessão." }`.
* **Erros:** vêm sempre como `{ "erro": "mensagem" }`, com o código HTTP adequado (400 dados inválidos, 401 sem sessão, 403 sem permissão, 404 não encontrado, 409 conflito, 500 erro no servidor).
* **Organização (MVC):** rota → controller → model (SQL) → view (JSON).

## Resumo

| Método | URL | Para que serve |
|---|---|---|
| GET | `/api/saude` | Ver se a API e a BD estão a funcionar |
| POST | `/api/auth/registo` | Criar conta |
| POST | `/api/auth/login` | Entrar |
| GET | `/api/auth/eu` | Dados do utilizador com sessão |
| PATCH | `/api/auth/eu` | Alterar o nome e a zona |
| POST | `/api/auth/recuperar` | Pedir um código para repor a palavra-passe |
| POST | `/api/auth/repor` | Repor a palavra-passe com o código |
| DELETE | `/api/auth/conta` | Apagar a conta e os dados |
| GET | `/api/categorias` | Listar categorias |
| GET | `/api/dispositivos` | Listar aparelhos (catálogo) |
| POST | `/api/dispositivos` | Publicar um aparelho |
| PATCH | `/api/dispositivos/:id` | Editar um anúncio (só o dono) |
| DELETE | `/api/dispositivos/:id` | Remover um anúncio (só o dono) |
| GET | `/api/dispositivos/:id/avaliacoes` | Opiniões de quem alugou |
| POST | `/api/dispositivos/:id/fotografias` | Enviar uma fotografia (só o dono) |
| DELETE | `/api/dispositivos/:id/fotografias/:fotoId` | Apagar uma fotografia (só o dono) |
| GET | `/api/reservas` | As minhas reservas (como arrendatário e como dono) |
| POST | `/api/reservas` | Pedir uma reserva |
| POST | `/api/reservas/:id/cancelar` | Cancelar um pedido (quem pediu) |
| POST | `/api/reservas/:id/aceitar` | Aceitar um pedido (o dono) |
| POST | `/api/reservas/:id/recusar` | Recusar um pedido (o dono) |
| POST | `/api/reservas/:id/levantamento` | Confirmar a entrega (o dono) |
| POST | `/api/reservas/:id/devolucao` | Confirmar a devolução (o dono) |
| POST | `/api/reservas/:id/avaliacao` | Avaliar o aparelho (quem alugou) |
| GET | `/uploads/...` | Ficheiros das fotografias |

---

## Estado da API

**GET** `/api/saude` → `200 { "ok": true, "base": "share_it" }`. Se a base não responder: `500`.

---

## Contas

### Criar conta

**POST** `/api/auth/registo`

```json
{ "nome": "Ana Silva", "email": "ana@exemplo.pt", "palavraPasse": "123456" }
```

* `201 { "token": "...", "utilizador": { ... } }`
* `400` nome com menos de 2 letras, email sem `@` ou palavra-passe com menos de 6 caracteres
* `409 { "erro": "Já existe uma conta com este email." }`

### Entrar

**POST** `/api/auth/login` · `{ "email": "...", "palavraPasse": "..." }`

* `200 { "token": "eyJ...", "utilizador": Utilizador }`
* `401 { "erro": "Email ou palavra-passe incorretos." }`

**Utilizador** (nunca inclui a palavra-passe):

```json
{ "id": 4, "nome": "Ana Lukati", "email": "ana.lukati@outlook.pt",
  "localizacao": "Almada", "avaliacao": 4.5, "avaliacoes": 4 }
```

`avaliacao` é a média das avaliações dos dispositivos deste utilizador (0 se não houver).

### Os meus dados

* **GET** `/api/auth/eu` → `200 Utilizador`
* **PATCH** `/api/auth/eu` · `{ "nome": "Paula Antunes", "localizacao": "Loures" }` → `200 Utilizador` · `400` nome inválido

### Recuperar a palavra-passe

1. **POST** `/api/auth/recuperar` · `{ "email": "alvaro.bravo@sapo.pt" }` → `200 { "ok": true }`
   Responde igual com ou sem conta, para não revelar que emails existem. Se a conta existir, gera um código de 6 números, válido 15 minutos. **Não há servidor de email: o envio é simulado e o código aparece no terminal da API** (`[email simulado] Código para ...`).
2. **POST** `/api/auth/repor` · `{ "email": "...", "codigo": "123456", "palavraPasse": "nova123" }`
   * `200 { "ok": true }`
   * `400 { "erro": "Código inválido ou expirado. Peça um novo código." }` (cada código só serve uma vez e aceita 5 tentativas)

### Apagar a conta

**DELETE** `/api/auth/conta` → `200 { "ok": true }`. Apaga numa transação as avaliações, o histórico e as reservas, as fotografias, disponibilidades e condições dos seus dispositivos, os dispositivos e o utilizador (RGPD).

---

## Categorias

**GET** `/api/categorias` → `200 ["Áudio", "Drones", "Fotografia", "Gaming", "Informática"]` (por ordem alfabética, com a base de exemplo)

---

## Dispositivos

### Catálogo

**GET** `/api/dispositivos` → `200 [Dispositivo, ...]`

```json
{
  "id": 6, "nome": "Sony PlayStation 5", "marca": "Sony", "modelo": "PlayStation 5",
  "categoria": "Gaming", "donoId": 3, "donoNome": "Bruno Baya",
  "precoDia": 10, "distanciaKm": 14.1, "zona": "Odivelas",
  "estado": "Bom", "descricao": "Consola com 2 comandos e 3 jogos",
  "donoVerificado": false, "avaliacao": 5, "avaliacoes": 4,
  "fotografias": [ { "id": 9, "url": "uploads/dispositivos/6_1.jpg" } ],
  "diasOcupados": [19, 20]
}
```

* `estado`: condição atual (última linha de `dispcondicao`): `Novo`, `Muito bom`, `Bom` ou `Usado`.
* `distanciaKm`: distância aproximada entre a zona do utilizador e a do aparelho (0 nos aparelhos do próprio).
* `diasOcupados`: dias (0 = hoje, até 20) fora das janelas de disponibilidade ou com reservas ativas.

### Publicar e editar

**POST** `/api/dispositivos` e **PATCH** `/api/dispositivos/:id` recebem o mesmo corpo:

```json
{ "marca": "Nintendo", "modelo": "Switch OLED", "categoria": "Gaming",
  "estado": "Muito bom", "descricao": "Com 2 comandos", "precoDia": 10, "localizacao": "Odivelas" }
```

* POST → `201 { "id": 11 }`. Cria também a primeira condição e uma disponibilidade de 365 dias, numa transação.
* PATCH → `200 { "id": 11 }`. Se a condição mudar, acrescenta uma linha a `dispcondicao`.
* `400` modelo vazio, estado fora de `Novo / Muito bom / Bom / Usado`, preço inválido ou categoria inexistente
* `403` o aparelho não é do utilizador · `404` não existe

### Remover

**DELETE** `/api/dispositivos/:id` → `204`
* `409` se houver reservas pendentes, confirmadas ou a decorrer
* Apaga também as avaliações, reservas antigas, fotografias, disponibilidades e condições.

### Fotografias

**POST** `/api/dispositivos/:id/fotografias` · `{ "imagem": "<base64>", "extensao": "jpg" }`
* `201 { "id": 15, "url": "/uploads/dispositivos/11_7c50d0.jpg" }`
* `400` formato diferente de JPG, PNG ou WEBP, ou imagem com mais de 5 MB · `409` já tem 5 fotografias

**DELETE** `/api/dispositivos/:id/fotografias/:fotoId` → `204` (apaga também o ficheiro)

As imagens ficam em `backend/uploads/dispositivos/` e são servidas em `GET /uploads/...`.

### Opiniões

**GET** `/api/dispositivos/:id/avaliacoes`

```json
[ { "id": 3, "nota": 4, "comentario": "Muito bom", "data": "2026-12-03", "autor": "Paula Antunes" } ]
```

---

## Reservas

### As minhas reservas

**GET** `/api/reservas` → `200 [Reserva, ...]`

```json
{
  "id": 21, "dispositivo": Dispositivo, "souArrendatario": true,
  "outraPessoa": "Ana Lukati", "inicioDia": -1, "dias": 2,
  "estado": "Confirmada", "codigo": "a1f3...", "codigoDevolucao": "b7e2...",
  "estadoLevantamento": null, "estadoDevolucao": null,
  "jaAvaliei": false, "podeAvaliar": false
}
```

* `estado`: estado atual (última linha de `reservaestado`): `Pendente`, `Confirmada`, `A decorrer`, `Concluída`, `Cancelada` ou `Recusada`.
* `inicioDia`: dias a partir de hoje (negativo = passado).
* `podeAvaliar`: `true` só para quem alugou, com a reserva concluída e o aparelho ainda por avaliar.

### Pedir uma reserva

**POST** `/api/reservas` · `{ "dispositivoId": 7, "inicioDia": 5, "dias": 3 }`
* `201 { "id": 8 }` (fica **pendente**; preço = preço por dia × dias)
* `400` datas fora dos próximos 21 dias, ou o aparelho é do próprio
* `404` aparelho não existe · `409` há dias ocupados nesse intervalo

### Mudar o estado

Cada mudança acrescenta uma linha a `reservaestado`, com a data e a hora.

| Pedido | Quem | Estado necessário | Passa a |
|---|---|---|---|
| `POST /api/reservas/:id/cancelar` | quem pediu | pendente | cancelada |
| `POST /api/reservas/:id/aceitar` | o dono | pendente | confirmada |
| `POST /api/reservas/:id/recusar` | o dono | pendente | recusada |
| `POST /api/reservas/:id/levantamento` | o dono | confirmada | em curso |
| `POST /api/reservas/:id/devolucao` | o dono | em curso | concluída |

O levantamento e a devolução recebem `{ "codigo": "<token lido no QR Code>", "estado": "Bom estado" }`:
* `200 { "ok": true }` · `400` código errado ou estado vazio
* `403` a reserva não é do utilizador · `409` o estado atual não permite a mudança

### Avaliar o aparelho

**POST** `/api/reservas/:id/avaliacao` · `{ "nota": 5, "comentario": "Tudo certo" }`
* `201 { "id": 3 }` (grava na tabela `rating`)
* `400` nota fora de 1 a 5 ou comentário com mais de 255 caracteres
* `403` não foi quem alugou · `409` a reserva não está concluída, ou já avaliou este aparelho
