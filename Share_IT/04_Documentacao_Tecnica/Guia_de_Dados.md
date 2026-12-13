# Guia de Dados (BD de exemplo · versão final)

Explica os dados que o `database/populate.sql` põe na base, para os testes e a demonstração. São os dados do Guia de Dados do Relatório de Bases de Dados (`Documentos/Relatorio_BD_g07.pdf`): sete personas com padrões de utilização diferentes, onze dispositivos e vinte e três reservas entre setembro e dezembro de 2026.

Todas as contas têm a palavra-passe **123456**.

| Tabela | Registos |
|---|---|
| utilizador | 7 |
| categoria | 5 |
| condicao | 4 (novo, muito bom, bom, usado) |
| estado | 5 (pendente, confirmada, em_curso, concluida, cancelada) |
| dispositivo | 11 |
| fotografia | 17 |
| disponibilidade | 11 (todas de 1 de setembro a 31 de dezembro de 2026) |
| reserva | 23 |
| reservaestado | 82 |
| rating | 18 |

A API acrescenta o estado `recusada` à tabela `estado` quando arranca, para o dono poder recusar pedidos.

## Utilizadores

| id | Persona | Nome | Email | Zona | Papel |
|---|---|---|---|---|---|
| 1 | Persona 1 | Jacinto João | jacinto.joao@gmail.com | Lisboa | Dono e arrendatário (fotógrafo amador) |
| 2 | Persona 2 | Paula Antunes | paula.antunes@sapo.pt | Loures | Dona (equipamento de som) |
| 3 | Persona 3 | Bruno Baya | bruno.baya@gmail.com | Odivelas | Dono e arrendatário (estudante e gamer) |
| 4 | Persona 4 | Ana Lukati | ana.lukati@outlook.pt | Almada | Dona (equipamento de informática) |
| 5 | Persona 5 | Charlie Alexandre | charlie.alexandre@gmail.com | Lisboa | Arrendatário de fim de semana |
| 6 | Persona 6 | Carolina Mendes | carolina.mendes@gmail.com | Sintra | Arrendatária ocasional (criadora de conteúdo) |
| 7 | Persona 7 | Álvaro Bravo | alvaro.bravo@sapo.pt | Amadora | Arrendatário de longa duração |

## Categorias e dispositivos

Cinco categorias: Fotografia, Áudio, Gaming, Informática e Drones.

| id | Dispositivo | Categoria | Dono | Condição | €/dia | Reservas |
|---|---|---|---|---|---|---|
| 1 | Canon EOS R50 | Fotografia | Jacinto | muito bom | 15,00 | 2 |
| 2 | Sony Alpha 7 III | Fotografia | Jacinto | bom | 25,00 | 1 |
| 3 | DJI Mini 4 Pro | Drones | Jacinto | novo | 30,00 | 2 |
| 4 | JBL PartyBox 310 | Áudio | Paula | muito bom | 12,50 | 3 |
| 5 | Bose QuietComfort 45 | Áudio | Paula | bom | 5,00 | 1 |
| 6 | Sony PlayStation 5 | Gaming | Bruno | bom | 10,00 | 4 |
| 7 | Nintendo Switch OLED | Gaming | Bruno | muito bom | 8,00 | 2 |
| 8 | Meta Quest 3 | Gaming | Bruno | novo | 12,00 | 2 |
| 9 | Apple MacBook Air M2 | Informática | Ana Lukati | muito bom | 20,00 | 2 |
| 10 | Apple iPad Pro 11" | Informática | Ana Lukati | bom | 15,00 | 1 |
| 11 | Epson EF-12 (projetor) | Informática | Ana Lukati | muito bom | 18,00 | 3 (1 cancelada) |

* Todos os dispositivos estão disponíveis de **1 de setembro a 31 de dezembro de 2026**. Depois dessa data a app mostra todos os dias como ocupados; para testar mais tarde, alarguem as janelas com `update disponibilidade set dsp_data_fim = '2027-12-31';`.
* Cada dispositivo tem a morada de levantamento e 1 ou 2 fotografias. As fotografias são caminhos de exemplo sem ficheiro: a app mostra o ícone da categoria. As fotografias enviadas pela app ficam em `backend/uploads/`.
* O Relatório de BD indica 2 reservas para o projetor Epson EF-12; o populate tem 3, porque conta também a reserva cancelada do Charlie (31/10 – 01/11).

## Reservas

| id | Quem aluga | Dispositivo | Datas (2026) | Dias | Total | Estado | Rating |
|---|---|---|---|---|---|---|---|
| 1 | Álvaro | Sony Alpha 7 III | 07/09 – 13/09 | 7 | 175,00 € | concluída | 5 |
| 2 | Carolina | Canon EOS R50 | 19/09 – 21/09 | 3 | 45,00 € | concluída | 5 |
| 3 | Jacinto | JBL PartyBox 310 | 26/09 – 27/09 | 2 | 25,00 € | concluída | 5 |
| 4 | Charlie | PlayStation 5 | 03/10 – 04/10 | 2 | 20,00 € | concluída | 5 |
| 5 | Charlie | JBL PartyBox 310 | 10/10 – 11/10 | 2 | 25,00 € | concluída | 5 |
| 6 | Carolina | DJI Mini 4 Pro | 15/10 – 17/10 | 3 | 90,00 € | concluída | 4 |
| 7 | Charlie | Nintendo Switch OLED | 17/10 – 18/10 | 2 | 16,00 € | concluída | 4 |
| 8 | Álvaro | iPad Pro 11" | 19/10 – 25/10 | 7 | 105,00 € | concluída | 4 |
| 9 | Charlie | PlayStation 5 | 24/10 – 25/10 | 2 | 20,00 € | concluída | 5 |
| 10 | Bruno | MacBook Air M2 | 26/10 – 30/10 | 5 | 100,00 € | concluída | 5 |
| 11 | Charlie | Epson EF-12 | 31/10 – 01/11 | 2 | 36,00 € | cancelada | – |
| 12 | Charlie | Meta Quest 3 | 07/11 – 08/11 | 2 | 24,00 € | concluída | 4 |
| 13 | Jacinto | Epson EF-12 | 07/11 – 08/11 | 2 | 36,00 € | concluída | 4 |
| 14 | Carolina | MacBook Air M2 | 09/11 – 12/11 | 4 | 80,00 € | concluída | 5 |
| 15 | Charlie | PlayStation 5 | 14/11 – 15/11 | 2 | 20,00 € | concluída | 5 |
| 16 | Charlie | JBL PartyBox 310 | 21/11 – 22/11 | 2 | 25,00 € | concluída | 4 |
| 17 | Álvaro | DJI Mini 4 Pro | 23/11 – 29/11 | 7 | 210,00 € | concluída | 3 |
| 18 | Charlie | Nintendo Switch OLED | 28/11 – 29/11 | 2 | 16,00 € | concluída | 5 |
| 19 | Charlie | PlayStation 5 | 05/12 – 06/12 | 2 | 20,00 € | concluída | 5 |
| 20 | Bruno | Canon EOS R50 | 10/12 – 11/12 | 2 | 30,00 € | confirmada | – |
| 21 | Charlie | Epson EF-12 | 12/12 – 13/12 | 2 | 36,00 € | confirmada | – |
| 22 | Carolina | Bose QuietComfort 45 | 18/12 – 20/12 | 3 | 15,00 € | pendente | – |
| 23 | Álvaro | Meta Quest 3 | 21/12 – 27/12 | 7 | 84,00 € | confirmada | – |

* **18 concluídas** (todas com rating e comentário), **3 confirmadas**, **1 pendente** e **1 cancelada**.
* Cada reserva tem o histórico de estados em `reservaestado` (pendente → confirmada → em_curso → concluida, ou pendente → confirmada → cancelada) e, nas concluídas, o estado do aparelho registado no levantamento e na devolução.
* A reserva 17 mostra um caso de desgaste: o DJI Mini 4 Pro foi devolvido com «Uma das baterias com pouca autonomia», e o Álvaro deu-lhe 3 estrelas.
* As regras da base são respeitadas: ninguém aluga um dispositivo seu e o mesmo dispositivo nunca tem duas reservas ativas sobrepostas.

## Contas usadas nos guiões de teste

| Persona dos guiões | Conta | Porquê |
|---|---|---|
| Lukati (aluga) | `ana.lukati@outlook.pt` | Ainda não alugou nem avaliou a PlayStation 5 |
| Miguel (dono da PlayStation 5) | `bruno.baya@gmail.com` | É o dono da PlayStation 5, da Switch e da Quest 3 |
| Rui (desconfiado) | `alvaro.bravo@sapo.pt` | Consulta a Canon EOS R50 e as opiniões antes de decidir |

O `charlie.alexandre@gmail.com` é a conta com mais histórico (11 reservas), boa para mostrar a lista de reservas em vários estados. Para voltar ao início, corram outra vez o `create.sql` e o `populate.sql`.

## Regra do preço total

Na base e na API, o preço total conta **dias** e não noites: um aluguer de 26/09 a 27/09 são 2 dias (12,50 € × 2 = 25,00 €).
