# Personas e Guiões de Teste (versão final)

As personas vêm do questionário que fizemos na Fase 1 de Interfaces e Usabilidade (6 participantes). Mantivemos as duas da proposta (Lukati e Miguel) e acrescentámos o Rui.

## Personas

### Lukati, 20 anos – quem aluga

| | |
|---|---|
| **Quem é** | Estudante. Decide perto do fim de semana, com pouco tempo e pouco dinheiro. |
| **O que quer** | Jogar PS5 num fim de semana com os amigos sem comprar a consola. |
| **O que o preocupa** | Ser culpado por estragos que já existiam e o dono não aparecer. |
| **Frase** | «Quero jogar este fim de semana, não comprar uma consola.» |

### Miguel, 34 anos – quem publica

| | |
|---|---|
| **Quem é** | Funcionário de escritório. Tem uma televisão 4K e um iPad parados. |
| **O que quer** | Ganhar algum dinheiro com os aparelhos, em segurança. |
| **O que o preocupa** | Não receber o aparelho em bom estado e que saibam a sua morada. |
| **Frase** | «Os aparelhos parados cá em casa podiam estar a render.» |

### Rui, 38 anos – o desconfiado

| | |
|---|---|
| **Quem é** | Trabalhador-estudante. Já teve uma má experiência e ficou sem um telemóvel. |
| **O que quer** | Alugar uma câmara durante mais de uma semana. |
| **O que o preocupa** | Não confia em desconhecidos; quer ver o dono e o estado do aparelho antes de pedir. |
| **Frase** | «Já me falharam uma vez: mostrem-me que posso confiar.» |

## Guiões de teste

Para testar usamos a base de dados de exemplo, com os dados do Relatório de Bases de Dados (palavra-passe de todas as contas: `123456`). Cada persona usa sempre a mesma conta:

| Persona | Conta de teste | Papel nos testes |
|---|---|---|
| Lukati | `ana.lukati@outlook.pt` | Aluga a PlayStation 5 |
| Miguel | `bruno.baya@gmail.com` | Dono da PlayStation 5; publica aparelhos e responde a pedidos |
| Rui | `alvaro.bravo@sapo.pt` | Consulta uma câmara antes de decidir |

Os guiões 1, 3, 4 e 6 seguem a mesma reserva: o Lukati pede a PlayStation 5, o Miguel aceita, entrega-a e recebe-a de volta, e o Lukati avalia.

As datas da base de exemplo são fixas (setembro a dezembro de 2026) e os aparelhos estão disponíveis até 31 de dezembro de 2026. Para testar depois dessa data, alarguem a disponibilidade como explica o [Guia de Dados](Guia_de_Dados.md).

### Guião 1 (principal) – Lukati aluga um aparelho

1. Entra com `ana.lukati@outlook.pt`.
2. No separador **Explorar**, toca na categoria **Gaming**.
3. Toca na **Sony PlayStation 5** e vê a descrição, o estado, as opiniões e o calendário.
4. Toca no primeiro e no último dia de um fim de semana livre (3 dias). A app mostra o preço total (10 € × 3 = 30 €).
5. Toca em **Pedir reserva**, confere o resumo e toca em **Confirmar pedido**.
6. A app mostra «Pedido enviado» e o pedido aparece em **Reservas → Os meus pedidos** como **Pendente**.

**Se escolher um intervalo com dias ocupados** (por exemplo, a Meta Quest 3 está reservada de 21 a 27 de dezembro), a app avisa e não deixa continuar.

### Guião 2 – Miguel publica um aparelho

1. Entra com `bruno.baya@gmail.com` e abre o separador **Aparelhos**.
2. Toca em **Adicionar aparelho**.
3. Escreve o modelo (ex.: «Xbox Series S») e escolhe a categoria **Gaming**. A app sugere um preço.
4. Escolhe o estado (Novo, Muito bom, Bom ou Usado), escreve uma descrição, junta fotografias da galeria ou da câmara, define o preço e a zona.
5. Toca em **Publicar** e confirma. O aparelho aparece em «Os meus aparelhos».

**Se faltar um campo**, a app mostra o erro a vermelho. **Se quiser acabar mais tarde**, toca em **Rascunho**: o anúncio fica guardado no telemóvel.

### Guião 3 – Miguel responde ao pedido do Lukati

1. Com `bruno.baya@gmail.com`, abre **Reservas → Recebidos**.
2. Toca no pedido da **PlayStation 5** (arrendatária: Ana Lukati).
3. Toca em **Aceitar pedido**. A reserva passa a **Confirmada**.

**Em alternativa**, toca em **Recusar** e confirma; a reserva passa a **Recusada** e as datas ficam livres.

### Guião 4 – Levantar e devolver com QR Code

1. O Lukati (`ana.lukati@outlook.pt`) abre a reserva da PlayStation 5 e toca em **Mostrar código de levantamento**.
2. O Miguel (`bruno.baya@gmail.com`) abre a mesma reserva em **Recebidos** e toca em **Ler código e confirmar entrega**.
3. O Miguel aponta a câmara para o QR Code do Lukati (ou escreve o código que aparece por baixo), escolhe o estado do aparelho e confirma. A reserva passa a **A decorrer**.
4. No fim, o Lukati toca em **Devolver** e mostra o código de devolução.
5. O Miguel lê o código, regista o estado e confirma. A reserva passa a **Concluída**.

**Se o código estiver errado**, a reserva não muda.

### Guião 5 – Rui consulta antes de decidir

1. Entra com `alvaro.bravo@sapo.pt`.
2. Em **Explorar**, toca na categoria **Fotografia** e abre a **Canon EOS R50**.
3. Lê quem é o dono (Jacinto João), a descrição, o estado declarado, as opiniões e as regras (entrega com QR Code; cancelamento grátis até 24 h antes).
4. Escolhe 4 dias livres no calendário. A app mostra o total (15 € × 4 = 60 €).
5. Toca em **Pedir reserva** e **Confirmar pedido**. O pedido fica **Pendente**.
6. O Rui muda de ideias: em **Reservas → Os meus pedidos** abre o pedido, toca em **Cancelar pedido** e confirma. A reserva passa a **Cancelada**.

### Guião 6 – Lukati avalia a PlayStation 5

1. Depois da devolução (Guião 4), o Lukati abre a reserva em **Reservas → Os meus pedidos**. Está **Concluída**.
2. Toca em **Avaliar aparelho**, escolhe 4 estrelas e escreve «Estava como no anúncio».
3. Toca em **Enviar avaliação**. A reserva mostra «Já avaliou este aparelho».
4. Qualquer pessoa que abra a PlayStation 5 vê a nova média e a opinião em **Opiniões**.

**Se tentar avaliar outra vez** o mesmo aparelho, a app não mostra o botão (e a API responde 409).

### Guião 7 – Rui esqueceu-se da palavra-passe

1. No ecrã **Iniciar sessão**, o Rui toca em **Esqueci-me da palavra-passe**.
2. Escreve `alvaro.bravo@sapo.pt` e toca em **Enviar código**.
3. O código de 6 números aparece no terminal da API (o envio do email é simulado).
4. Escreve o código e a nova palavra-passe duas vezes e toca em **Guardar palavra-passe**.
5. Volta ao login com o email preenchido e entra com a nova palavra-passe.

**Se o código estiver errado ou tiver mais de 15 minutos**, a app avisa e pode pedir outro código.
