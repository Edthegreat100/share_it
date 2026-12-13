# Share IT

**Aplicação móvel de arrendamento de dispositivos eletrónicos**

**Relatório Intermédio (2.ª entrega)** · Licenciatura em Engenharia Informática · 3.º semestre · 2026-2027

Universidade Europeia · IADE – Faculdade de Design, Tecnologia e Comunicação

**Grupo g07:** Augusto Mendes (20252082) · Bernardo Bravo (20251740) · Denzel Antunes (20251702) · Guilherme Rodrigues (20251680)

**Repositório:** https://github.com/Edthegreat100/share_it

---

## 1. Identificação

| | |
|---|---|
| Universidade | Universidade Europeia · IADE |
| Curso | Licenciatura em Engenharia Informática, 3.º semestre, 2026-2027 |
| Projeto | Share IT – aluguer de aparelhos eletrónicos entre pessoas |
| Grupo | g07 – Augusto Mendes, Bernardo Bravo, Denzel Antunes, Guilherme Rodrigues |
| Repositório | https://github.com/Edthegreat100/share_it |
| Entrega | 2.ª entrega, 06.11.2026 |

Este relatório atualiza a Proposta v1 e acrescenta o que a 2.ª entrega pede: personas e guiões finais, diagrama de classes, documentação REST, dicionário de dados e guia de dados.

## 2. Palavras-chave

Economia partilhada; aluguer de aparelhos; aplicação móvel; Flutter; REST; MySQL; QR Code.

## 3. A aplicação e o problema

O Share IT é uma app onde as pessoas alugam, por poucos dias, aparelhos eletrónicos de outros utilizadores (consolas, câmaras, televisões, tablets, colunas...).

**Problema:** comprar um aparelho caro para o usar poucas vezes não compensa, e muitos aparelhos ficam parados em casa. Hoje estes empréstimos fazem-se em redes sociais ou sites de anúncios, sem calendário, sem garantias e sem registo do estado do aparelho. No nosso questionário, 5 em 6 pessoas precisaram de um aparelho por poucos dias no último ano.

**Solução:** uma app com anúncios, pesquisa de aparelhos perto de nós, reserva por calendário e entrega e devolução confirmadas com QR Code, ficando registado o estado do aparelho.

## 4. Objetivos

* Fazer uma app em Flutter ligada a uma API em Node.js e a uma base de dados MySQL.
* Permitir publicar, procurar, reservar, levantar e devolver aparelhos.
* Dar confiança às pessoas com o QR Code e o registo do estado.
* Cumprir o RGPD e usar só dados inventados.
* Usar o método de Monte Carlo (Matemática Discreta) para sugerir preços.

**Motivação:** usar mais tempo os aparelhos que já existem e produzir menos lixo eletrónico (62 milhões de toneladas em 2022, segundo a ITU e a UNITAR).

## 5. Público-alvo

* **Quem aluga:** estudantes e jovens (18–35 anos), famílias, pequenos criadores de conteúdo.
* **Quem publica:** pessoas com aparelhos parados em casa.
* **Eventos e viagens:** quem precisa de um ecrã, projetor ou tablet durante 1 a 3 dias.

## 6. Aplicações semelhantes

| Aplicação | Em Portugal? | Diferença para o Share IT |
|---|---|---|
| Grover | Não | É uma empresa que aluga o seu stock por meses |
| Hygglo | Não | Aluga todo o tipo de objetos |
| Shar | Sim | Também aluga todo o tipo de objetos |
| Alluga | Sim | Também aluga todo o tipo de objetos |
| OLX / CustoJusto | Sim | Só anúncios: sem calendário, reservas nem confirmação da entrega |

O Share IT é só para aparelhos eletrónicos e junta mapa, calendário e QR Code na mesma app.

## 7. Personas, casos de utilização e guiões

As personas vêm do questionário que fizemos na Fase 1 de Interfaces e Usabilidade (6 participantes). Mantivemos as duas da proposta (Lukati e Miguel) e acrescentámos o Rui.

### Personas

#### Lukati, 20 anos – quem aluga

| | |
|---|---|
| **Quem é** | Estudante. Decide perto do fim de semana, com pouco tempo e pouco dinheiro. |
| **O que quer** | Jogar PS5 num fim de semana com os amigos sem comprar a consola. |
| **O que o preocupa** | Ser culpado por estragos que já existiam e o dono não aparecer. |
| **Frase** | «Quero jogar este fim de semana, não comprar uma consola.» |

#### Miguel, 34 anos – quem publica

| | |
|---|---|
| **Quem é** | Funcionário de escritório. Tem uma televisão 4K e um iPad parados. |
| **O que quer** | Ganhar algum dinheiro com os aparelhos, em segurança. |
| **O que o preocupa** | Não receber o aparelho em bom estado e que saibam a sua morada. |
| **Frase** | «Os aparelhos parados cá em casa podiam estar a render.» |

#### Rui, 38 anos – o desconfiado

| | |
|---|---|
| **Quem é** | Trabalhador-estudante. Já teve uma má experiência e ficou sem um telemóvel. |
| **O que quer** | Alugar uma câmara durante mais de uma semana. |
| **O que o preocupa** | Não confia em desconhecidos; quer ver o dono e o estado do aparelho antes de pedir. |
| **Frase** | «Já me falharam uma vez: mostrem-me que posso confiar.» |

### Casos de utilização

#### UC1 – Alugar um aparelho (caso principal)

**Ator:** quem aluga · **Pré-condição:** sessão iniciada

1. Abre **Explorar** e vê os aparelhos em lista ou no mapa.
2. Filtra por categoria ou distância, ou pesquisa por texto.
3. Abre um aparelho e vê a descrição, o estado, o dono e o calendário.
4. Escolhe o primeiro e o último dia livres e vê o preço total.
5. Pede a reserva (fica **pendente**); o dono aceita (fica **confirmada**).
6. No levantamento mostra o QR Code; o dono lê-o e regista o estado do aparelho (fica **em curso**).

**Resultado:** o aparelho é entregue com o estado registado.
**Alternativas:** se houver dias ocupados, a app não deixa pedir; o dono pode recusar; quem pediu pode cancelar enquanto o pedido está pendente.

#### UC2 – Publicar um aparelho

**Ator:** dono · **Pré-condição:** sessão iniciada

1. Em **Aparelhos**, toca em **Adicionar aparelho**.
2. Escreve o modelo, escolhe a categoria e o estado e escreve uma descrição.
3. Vê o preço sugerido e define o preço por dia.
4. Escolhe a zona de levantamento e publica.

**Resultado:** o aparelho aparece em «Os meus aparelhos» e fica disponível durante um ano.
**Nesta versão:** ainda sem fotografias, marca nem local no mapa (3.ª entrega).

#### UC3 – Devolver o aparelho

**Atores:** quem aluga e dono · **Pré-condição:** reserva em curso

1. Quem aluga abre a reserva e toca em **Devolver**; a app pede confirmação.
2. A app mostra o QR Code de devolução, criado pelo servidor.
3. O dono lê o código e regista o estado do aparelho.
4. A reserva passa a **concluída**.

**Resultado:** ficam registados o estado na entrega e na devolução.
**Alternativa:** se o código estiver errado, a reserva não muda.

### Guiões de teste

Para testar usamos a base de dados de exemplo (palavra-passe de todas as contas: `123456`). Cada persona usa sempre a mesma conta:

| Persona | Conta de teste | Papel nos testes |
|---|---|---|
| Lukati | `paula.antunes@gmail.com` | Aluga a PlayStation 5 |
| Miguel | `ana@sapo.pt` | Dono da PlayStation 5; publica aparelhos e responde a pedidos |
| Rui | `rms@gmail.com` | Consulta uma câmara antes de decidir |

Os guiões 1, 3 e 4 seguem a mesma reserva: o Lukati pede a PlayStation 5, o Miguel aceita e depois entrega-a e recebe-a de volta.

#### Guião 1 (principal) – Lukati aluga um aparelho

1. Entra com `paula.antunes@gmail.com`.
2. No separador **Explorar**, toca na categoria **Consolas**.
3. Toca na **Sony PlayStation 5** e vê a descrição, o estado e o calendário.
4. Toca em 15/11 e em 17/11 (dias livres). A app mostra o preço total.
5. Toca em **Pedir reserva**, confere o resumo e toca em **Confirmar pedido**.
6. A app mostra «Pedido enviado» e o pedido aparece em **Reservas → Os meus pedidos** como **Pendente**.

**Se escolher um dia ocupado** (por exemplo 20/11), a app avisa e não deixa continuar.

#### Guião 2 – Miguel publica um aparelho

1. Entra com `ana@sapo.pt` e abre o separador **Aparelhos**.
2. Toca em **Adicionar aparelho**.
3. Escreve o modelo (ex.: «iPad 9.ª geração») e escolhe a categoria **Tablets**. A app sugere um preço.
4. Escolhe o estado, escreve uma descrição, define o preço e a zona.
5. Toca em **Publicar** e confirma. O aparelho aparece em «Os meus aparelhos».

**Se faltar um campo**, a app mostra o erro a vermelho.

#### Guião 3 – Miguel responde ao pedido do Lukati

1. Com `ana@sapo.pt`, abre **Reservas → Recebidos**.
2. Toca no pedido da **PlayStation 5** de 15 a 17/11 (arrendatária: Paula Antunes).
3. Toca em **Aceitar pedido**. A reserva passa a **Confirmada**.

**Em alternativa**, toca em **Recusar** e confirma; a reserva passa a **Recusada** e as datas ficam livres.

#### Guião 4 – Levantar e devolver com QR Code

1. O Lukati (`paula.antunes@gmail.com`) abre a reserva da PlayStation 5 e toca em **Mostrar código de levantamento**.
2. O Miguel (`ana@sapo.pt`) abre a mesma reserva em **Recebidos** e toca em **Ler código e confirmar entrega**.
3. O Miguel lê o código (nesta versão: **Simular leitura do código**), escolhe o estado do aparelho e confirma. A reserva passa a **A decorrer**.
4. No fim, o Lukati toca em **Devolver** e mostra o código de devolução.
5. O Miguel lê o código, regista o estado e confirma. A reserva passa a **Concluída**.

**Se o código estiver errado**, a reserva não muda.

#### Guião 5 – Rui consulta antes de decidir

1. Entra com `rms@gmail.com`.
2. Em **Explorar**, toca na categoria **Câmaras** e abre a **Canon EOS 250D**.
3. Lê quem é o dono, a descrição, o estado declarado e as regras (entrega com QR Code; cancelamento grátis até 24 h antes).
4. Escolhe 10 dias livres no calendário (ex.: 18 a 27/11). A app mostra o total (25 € x 10 = 250 €).
5. Toca em **Pedir reserva** e **Confirmar pedido**. O pedido fica **Pendente**.
6. O Rui muda de ideias: em **Reservas → Os meus pedidos** abre o pedido, toca em **Cancelar pedido** e confirma. A reserva passa a **Cancelada**.

## 8. A solução

### 8.1 Como funciona

A solução tem três partes: a **app** (Flutter), a **API** (Node.js) e a **base de dados** (MySQL). A app nunca fala diretamente com a base de dados: pede tudo à API, que verifica os pedidos e lê ou grava na base de dados.

![Arquitetura da solução](imagens/arquitetura.png)

As duas partes seguem MVC. Na app, os ecrãs (`screens/` e `widgets/`) só falam com os controladores (`controllers/`), que usam os modelos (`models/`) e o `ApiClient`. No servidor, cada pedido passa por uma rota (`routes/`), um controller (`controllers/`), um model com o SQL (`models/`) e uma view que monta o JSON (`views/`).

Cada reserva tem dois códigos aleatórios criados pelo servidor, um para o levantamento e outro para a devolução. A app mostra-os como QR Code e a API só aceita o código certo daquela reserva.

### 8.2 Requisitos e tecnologias

**Requisitos funcionais** (da Proposta v1):

* RF01 – Registar, entrar e sair.
* RF02 – Ver e editar o perfil e apagar a conta.
* RF03 – Publicar, editar e apagar aparelhos, com fotografias.
* RF04 – Procurar por texto, categoria e distância e ver no mapa.
* RF05 – Reservar um aparelho em datas livres.
* RF06 – O dono aceita ou recusa; quem aluga pode cancelar.
* RF07 – Confirmar a entrega e a devolução com QR Code e registar o estado.
* RF08 – Sugerir um preço por dia (Monte Carlo).

**Requisitos não funcionais:** funcionar em Android e iOS; palavras-passe guardadas de forma segura; cumprir o RGPD; respostas do servidor em menos de 2 segundos; interface simples e coerente.

**Requisitos técnicos:** telemóvel Android ou iOS com ligação à internet, GPS e câmara (QR Code e fotografias); servidor com Node.js e MySQL.

**Tecnologias:** Flutter e Dart (app) · Node.js e Express (API) · MySQL (base de dados) · JWT e bcrypt (login seguro) · GitHub, GitHub Projects e Figma (gestão e design).

### 8.3 O que já está feito

A versão alfa já tem a app a usar a API e a base de dados:

* Criar conta (com consentimento RGPD), entrar, sair e apagar a conta.
* Procurar aparelhos por texto, categoria e distância, em lista ou em mapa.
* Ver o detalhe de um aparelho com o calendário de dias livres e o preço total.
* Pedir uma reserva; o dono aceita ou recusa; quem pediu pode cancelar.
* Publicar um aparelho, com preço sugerido.
* Confirmar a entrega e a devolução com o código da reserva e registar o estado do aparelho.

**Falta para a 3.ª entrega:**

* Gerar o QR Code real e lê-lo com a câmara (agora a leitura é simulada).
* Usar o GPS e um mapa real (agora o mapa é ilustrativo).
* Fotografias dos aparelhos, editar e apagar aparelhos, editar o perfil.
* Sugestão de preço com Monte Carlo (agora usa a média da categoria).
* Mostrar a morada exata a quem tiver o pedido aceite e pedir a marca no formulário de publicar.
* Testes com utilizadores.

### 8.4 Unidades curriculares

| Unidade curricular | O que fizemos até agora |
|---|---|
| Programação de Dispositivos Móveis | App em Flutter ligada à API em Node.js; documentação REST |
| Bases de Dados | Modelo ER, create.sql, populate.sql, queries.sql, dicionário e guia de dados, BD Report |
| Interfaces e Usabilidade | Questionário, personas, avaliação heurística e Style Guide |
| Redes e Comunicação de Dados | Login com token e validação dos códigos do QR Code no servidor |
| Matemática Discreta | Por fazer (sugestão de preço com Monte Carlo) |
| Projeto Mobile | Relatórios, arquivo documental e GitHub Projects |

### 8.5 Ecrãs

Corrigimos os problemas encontrados na avaliação heurística dos primeiros mockups e criámos um Style Guide. A app segue esses ecrãs: menu inferior com 4 separadores, lista e mapa, calendário com dias livres e ocupados, preço total sempre visível e ecrãs diferentes para quem mostra e para quem lê o QR Code.

![Ecrãs segundo o Style Guide](imagens/ecras_alta_fidelidade.png)

Acrescentámos os mockups que faltavam na proposta: iniciar sessão, «Os meus aparelhos» e os pedidos recebidos.

![Mockups novos: iniciar sessão, os meus aparelhos e pedidos recebidos](imagens/mockups_novos.png)

### 8.6 Diagrama de classes

Diagrama conceptual com as classes principais e as relações entre elas.

![Diagrama de classes](imagens/diagrama_classes.png)

| Classe | O que representa |
|---|---|
| **Utilizador** | Pessoa registada. Pode publicar aparelhos e fazer reservas. |
| **Categoria** | Tipo de aparelho (Câmaras, Consolas, ...). |
| **Dispositivo** | Aparelho publicado. Sabe se está livre num período e calcula o preço. |
| **Fotografia** | Imagem de um dispositivo. |
| **Disponibilidade** | Período em que o dono deixa alugar o dispositivo. |
| **Reserva** | Pedido de aluguer. Pode ser aceite, recusada, cancelada e confirmada na entrega e na devolução. |

**Relações:** um utilizador tem vários dispositivos e várias reservas; uma categoria tem vários dispositivos; um dispositivo tem várias fotografias, disponibilidades e reservas. As fotografias e as disponibilidades não existem sem o dispositivo (composição).

Os estados possíveis estão nas enumerações **EstadoReserva** (pendente, confirmada, em curso, concluída, cancelada, recusada) e **EstadoDispositivo** (novo, muito bom, bom, usado).

### 8.7 Base de dados

A base de dados tem seis tabelas: `utilizador`, `categoria`, `dispositivo`, `fotografia`, `disponibilidade` e `reserva`. O modelo ER e o dicionário de dados estão no Anexo B e o guia de dados no Anexo C. O BD Report é entregue à parte.

### 8.8 Documentação REST

A lista de endpoints e a documentação completa estão no Anexo A.

### 8.9 RGPD

* Pedimos só nome, email e zona.
* Os outros utilizadores só veem a zona do aparelho, não a morada.
* As palavras-passe são guardadas cifradas (bcrypt).
* Qualquer pessoa pode apagar a conta e os seus dados.

### 8.10 O que o código faz nesta versão

O servidor segue MVC: cada pedido passa por uma rota, um controller, um model (SQL) e uma view (JSON), como mostra o diagrama da secção 8.1. A morada exata de levantamento ainda não é enviada pela API, que só mostra a zona; isso fica para a 3.ª entrega. O formulário de publicar ainda não pede a marca, por isso a API grava «—» (travessão) quando não é preenchida. As avaliações (sempre 0) e o «perfil verificado» (sempre falso) ainda são valores fixos na API. Os estados «aceite» e «ativa» da proposta passaram a chamar-se `confirmada` e `em_curso`, e acrescentámos o estado `recusada`.

## 9. Planeamento

### 9.1 Gráfico de Gantt

![Gráfico de Gantt atualizado](imagens/gantt.png)

As linhas verticais marcam as três entregas (04/10, 06/11 e 11/12) e a linha tracejada o dia de hoje.

### 9.2 Distribuição de tarefas

| Área | Responsável | Apoio |
|---|---|---|
| Gestão e documentação | Bernardo Bravo | Denzel Antunes |
| Design e usabilidade | Denzel Antunes | Guilherme Rodrigues |
| Base de dados | Guilherme Rodrigues | Augusto Mendes |
| API (Node.js) e documentação REST | Bernardo Bravo | Guilherme Rodrigues |
| App: estrutura, login, reservas e QR Code | Augusto Mendes | Bernardo Bravo |
| App: mapa, pesquisa e publicar aparelho | Denzel Antunes | Augusto Mendes |
| Matemática Discreta | Guilherme Rodrigues | Denzel Antunes |

### 9.3 Project Charter

| | |
|---|---|
| **Objetivo** | Entregar a app Share IT a funcionar no telemóvel na 3.ª entrega (11.12.2026). |
| **Âmbito** | App, API REST, base de dados e documentação. Extras só se houver tempo: avaliações, notificações e pagamento simulado com caução. Fora do projeto: pagamentos reais. |
| **Equipa** | Grupo g07 (4 elementos, ver 9.2), acompanhado pelos docentes das seis unidades curriculares. |
| **Marcos** | E1 – 04.10.2026, proposta (feito) · E2 – 06.11.2026, versão alfa (feito) · E3 – 11.12.2026, versão final, poster e vídeo. |
| **Riscos** | Atraso a ligar a app ao servidor (já resolvido); QR Code com a câmara e mapas difíceis; falta de tempo; para testar em iOS é preciso um Mac. |
| **O que fazemos** | Entregar um pouco todas as semanas, fazer primeiro o essencial e testar sobretudo em Android. |

### 9.4 WBS

| Pacote de trabalho | O que inclui | Estado |
|---|---|---|
| 1. Gestão e documentação | Relatórios, GitHub, GitHub Projects, arquivo documental | Em curso |
| 2. Design e usabilidade | Personas, mockups, Style Guide, testes com utilizadores | Feito, faltam os testes |
| 3. Base de dados | Modelo ER, create.sql, populate.sql, queries.sql | Feito |
| 4. Servidor (API) | API REST em MVC e a sua documentação | Feito (v1) |
| 5. App móvel | Ecrãs e funções em Flutter | Versão alfa feita |
| 6. Matemática Discreta | Sugestão de preço com Monte Carlo | Por fazer |
| 7. Testes | Testar a API e a app e corrigir erros | Em curso |
| 8. Apresentação final | Manual do utilizador, poster, vídeo, slides | Por fazer |

## 10. Conclusão

Cumprimos o que planeámos para a 2.ª entrega: a app já funciona ligada à API e à base de dados, e é possível fazer todo o percurso de um aluguer, desde pedir a reserva até confirmar a devolução. Até à 3.ª entrega queremos pôr a funcionar o QR Code com a câmara, o GPS, as fotografias e a sugestão de preço com Monte Carlo, testar a app com utilizadores e ter a app instalada no telemóvel na apresentação.

## 11. Bibliografia

**Documentos do projeto**

* Universidade Europeia (2026). Projeto Mobile – Project Briefing (L-EI), 2026-2027.
* Grupo g07 (2026). Share IT – Proposta Inicial do Projeto (v1). Universidade Europeia · IADE.
* Grupo g07 (2026). Share IT – Relatório de Projeto Fase 1: Estratégia UX. Universidade Europeia · IADE.
* Grupo g07 (2026). Share IT – Mobile App Style Guide. Universidade Europeia · IADE.
* Grupo g07 (2026). Questionário online (Google Forms). https://forms.gle/U3W6UT1WZfz74soA6
* Grupo g07 (2026). Mockups no Figma. https://www.figma.com/design/UfhkEFMtLLWcQRDhwDdaOt/PBL?node-id=0-1&t=QYVJVBWqZOaPhtSc-1

**Tecnologias**

* Flutter. Documentação oficial. https://docs.flutter.dev
* Dart. Documentação oficial. https://dart.dev/guides
* Dart. Pacote http. https://pub.dev/packages/http
* Node.js. Documentação oficial. https://nodejs.org
* Express. Documentação oficial. https://expressjs.com
* MySQL. MySQL 8.0 Reference Manual. https://dev.mysql.com/doc/refman/8.0/en/
* MySQL. MySQL 5.7 Reference Manual. https://dev.mysql.com/doc/refman/5.7/en/
* mysql2 (cliente MySQL para Node.js). https://www.npmjs.com/package/mysql2
* jsonwebtoken (JWT para Node.js). https://www.npmjs.com/package/jsonwebtoken
* bcryptjs (hash de palavras-passe). https://www.npmjs.com/package/bcryptjs
* Jones, M.; Bradley, J.; Sakimura, N. (2015). RFC 7519: JSON Web Token (JWT). https://www.rfc-editor.org/rfc/rfc7519
* Bocoup. Documenting your API. https://bocoup.com/blog/documenting-your-api
* Mermaid (diagramas). https://mermaid.js.org

**Usabilidade e design**

* Nielsen, J. (1994). 10 Usability Heuristics for User Interface Design. Nielsen Norman Group. https://www.nngroup.com/articles/ten-usability-heuristics/
* Nielsen, J. (1994). Severity Ratings for Usability Problems. Nielsen Norman Group. https://www.nngroup.com/articles/how-to-rate-the-severity-of-usability-problems/
* Nielsen, J. (2000). Why You Only Need to Test with 5 Users. Nielsen Norman Group. https://www.nngroup.com/articles/why-you-only-need-to-test-with-5-users/
* Nielsen, J.; Molich, R. (1990). Heuristic evaluation of user interfaces. Proceedings of CHI '90, ACM, 249–256. https://doi.org/10.1145/97243.97281
* Rocha, L. C.; Andrade, R. M. C.; Sampaio, A. L. (2014). Heurísticas para avaliar a usabilidade de aplicações móveis. TISE, 10, 367–378. https://www.tise.cl/volumen10/TISE2014/tise2014_submission_330.pdf
* Gibbons, S. (2018). Journey Mapping 101. Nielsen Norman Group. https://www.nngroup.com/articles/journey-mapping-101/
* Dykes, T. (2025). Personas Make Users Memorable. Nielsen Norman Group. https://www.nngroup.com/articles/persona/
* Dam, R. F.; Teo, Y. S. (s.d.). Personas – A Simple Introduction. Interaction Design Foundation. https://www.interaction-design.org/literature/article/personas-why-and-how-you-should-use-them
* Budiu, R. (2015). Basic Patterns for Mobile Navigation: A Primer. Nielsen Norman Group. https://www.nngroup.com/articles/mobile-navigation-patterns/
* Morville, P. (2004). User Experience Design (UX Honeycomb). Semantic Studios. https://semanticstudios.com/user_experience_design/
* Google (s.d.). Material Design 3. https://m3.material.io/
* Apple (s.d.). Human Interface Guidelines. https://developer.apple.com/design/human-interface-guidelines/
* W3C (2023). Web Content Accessibility Guidelines (WCAG) 2.2. https://www.w3.org/TR/WCAG22/

**Contexto e proteção de dados**

* ITU; UNITAR (2024). Global E-waste Monitor 2024. https://www.itu.int/pub/D-GEN-E_WASTE.01-2024
* Regulamento (UE) 2016/679 (RGPD), Parlamento Europeu e Conselho. https://eur-lex.europa.eu/eli/reg/2016/679/oj

**Aplicações semelhantes**

* Grover. https://www.grover.com/de-en
* Hygglo (2025). Fat Llama will become Hygglo on Nov 24th. https://blog.hygglo.com/2025/10/02/fat-llama-will-become-hygglo-on-nov-24th-why-when-and-what/
* Tek Notícias (2025). Nova app Shar quer «mudar o jogo» do aluguer de artigos. https://tek.sapo.pt/mobile/apps/artigos/nova-app-shar-quer-mudar-o-jogo-do-aluguer-de-artigos-em-nome-do-consumo-sustentavel/
* Alluga. https://www.alluga.pt
* OLX Portugal. https://www.olx.pt
* CustoJusto. https://www.custojusto.pt

**Ferramentas de inteligência artificial**

* Anthropic (2026). Claude [Modelo de linguagem de grande escala]. https://claude.ai
  (Nota: usado como ferramenta de apoio em partes do trabalho, como tabelas, diagramas, imagens, documentação e código. Todo o conteúdo foi revisto pelo grupo.)

Ligações consultadas entre 03.10.2026 e 08.11.2026.

<div style="page-break-before:always"></div>

## Anexo A – Documentação REST (v1)

Formato baseado em [Documenting your API (Bocoup)](https://bocoup.com/blog/documenting-your-api).

* **Endereço base:** `http://localhost:3000` (no emulador Android: `http://10.0.2.2:3000`)
* **Formato:** JSON
* **Sessão:** depois do login, a app envia o token no cabeçalho `Authorization: Bearer <token>`. Todos os endpoints menos `saude`, `registo` e `login` precisam de sessão; sem ela respondem `401 { "erro": "Inicie sessão." }`.
* **Erros:** vêm sempre como `{ "erro": "mensagem" }`.

| Método | URL | Para que serve |
|---|---|---|
| GET | `/api/saude` | Ver se a API e a BD estão a funcionar |
| POST | `/api/auth/registo` | Criar conta |
| POST | `/api/auth/login` | Entrar |
| GET | `/api/auth/eu` | Dados do utilizador com sessão |
| DELETE | `/api/auth/conta` | Apagar a conta |
| GET | `/api/categorias` | Listar categorias |
| GET | `/api/dispositivos` | Listar aparelhos |
| POST | `/api/dispositivos` | Publicar um aparelho |
| GET | `/api/reservas` | As minhas reservas |
| POST | `/api/reservas` | Pedir uma reserva |
| POST | `/api/reservas/:id/cancelar` | Cancelar um pedido |
| POST | `/api/reservas/:id/aceitar` | Aceitar um pedido |
| POST | `/api/reservas/:id/recusar` | Recusar um pedido |
| POST | `/api/reservas/:id/levantamento` | Confirmar a entrega |
| POST | `/api/reservas/:id/devolucao` | Confirmar a devolução |

---

### Estado da API

* **URL:** `/api/saude`
* **Method:** `GET`
* **URL Params:** nenhum
* **Data Params:** nenhum
* **Success Response:** `200` · `{ "ok": true, "base": "share_it" }`
* **Error Response:** `500` · `{ "erro": "Erro no servidor." }`
* **Sample Call:** `curl http://localhost:3000/api/saude`

---

### Criar conta

* **URL:** `/api/auth/registo`
* **Method:** `POST`
* **URL Params:** nenhum
* **Data Params:** `nome` (mín. 2 letras), `email`, `palavraPasse` (mín. 6 caracteres), `localizacao` (opcional)
  ```json
  { "nome": "Teresa Lima", "email": "teresa@exemplo.pt", "palavraPasse": "segredo1", "localizacao": "Lisboa" }
  ```
* **Success Response:** `201`
  ```json
  { "token": "eyJhbGciOi...", "utilizador": { "id": 7, "nome": "Teresa Lima", "email": "teresa@exemplo.pt", "localizacao": "Lisboa", "avaliacao": 0, "avaliacoes": 0 } }
  ```
* **Error Response:**
  * `400` · `{ "erro": "Introduz um email válido." }` (ou nome / palavra-passe inválidos)
  * `409` · `{ "erro": "Já existe uma conta com este email." }`
* **Sample Call:** `curl -X POST http://localhost:3000/api/auth/registo -H "Content-Type: application/json" -d '{"nome":"Teresa Lima","email":"teresa@exemplo.pt","palavraPasse":"segredo1"}'`

---

### Entrar

* **URL:** `/api/auth/login`
* **Method:** `POST`
* **URL Params:** nenhum
* **Data Params:** `email`, `palavraPasse`
  ```json
  { "email": "jpl@gmail.com", "palavraPasse": "123456" }
  ```
* **Success Response:** `200` · igual ao registo (`token` + `utilizador`)
* **Error Response:** `401` · `{ "erro": "Email ou palavra-passe incorretos." }`
* **Sample Call:** `curl -X POST http://localhost:3000/api/auth/login -H "Content-Type: application/json" -d '{"email":"jpl@gmail.com","palavraPasse":"123456"}'`

---

### Dados do utilizador

* **URL:** `/api/auth/eu`
* **Method:** `GET`
* **URL Params:** nenhum (precisa de sessão)
* **Data Params:** nenhum
* **Success Response:** `200` · `{ "id": 1, "nome": "Joaquim Pires Lopes", "email": "jpl@gmail.com", "localizacao": "Lisboa", "avaliacao": 0, "avaliacoes": 0 }`
* **Error Response:** `401` · `{ "erro": "Sessão expirada. Entre novamente." }`
* **Sample Call:** `curl http://localhost:3000/api/auth/eu -H "Authorization: Bearer $TOKEN"`

---

### Apagar conta

Apaga o utilizador, os seus aparelhos e as suas reservas (RGPD).

* **URL:** `/api/auth/conta`
* **Method:** `DELETE`
* **URL Params:** nenhum (precisa de sessão)
* **Data Params:** nenhum
* **Success Response:** `200` · `{ "ok": true }`
* **Error Response:** `401` · `{ "erro": "Inicie sessão." }`
* **Sample Call:** `curl -X DELETE http://localhost:3000/api/auth/conta -H "Authorization: Bearer $TOKEN"`

---

### Listar categorias

* **URL:** `/api/categorias`
* **Method:** `GET`
* **URL Params:** nenhum (precisa de sessão)
* **Data Params:** nenhum
* **Success Response:** `200` · `["Consolas", "Câmaras", "Drones", "Portáteis", "Smartphones", "Tablets"]`
* **Error Response:** `401` · `{ "erro": "Inicie sessão." }`
* **Sample Call:** `curl http://localhost:3000/api/categorias -H "Authorization: Bearer $TOKEN"`

---

### Listar aparelhos

* **URL:** `/api/dispositivos`
* **Method:** `GET`
* **URL Params:** nenhum (precisa de sessão)
* **Data Params:** nenhum
* **Success Response:** `200`
  ```json
  [{ "id": 10, "nome": "GoPro Hero 10", "categoria": "Câmaras", "donoId": 4, "donoNome": "Rui Manuel Silva",
     "precoDia": 15, "distanciaKm": 22.2, "zona": "Cascais", "estado": "muito bom",
     "descricao": "Com caixa estanque e acessórios", "donoVerificado": false, "diasOcupados": [] }]
  ```
  `diasOcupados` são os dias, a contar de hoje (0 a 20), em que o aparelho não pode ser reservado.
* **Error Response:** `401` · `{ "erro": "Inicie sessão." }`
* **Sample Call:** `curl http://localhost:3000/api/dispositivos -H "Authorization: Bearer $TOKEN"`

---

### Publicar aparelho

* **URL:** `/api/dispositivos`
* **Method:** `POST`
* **URL Params:** nenhum (precisa de sessão)
* **Data Params:** `modelo`, `categoria`, `estado`, `precoDia`, `descricao` (opcional), `localizacao` (opcional)
  ```json
  { "modelo": "PlayStation 5", "categoria": "Consolas", "estado": "bom", "precoDia": 18, "localizacao": "Lisboa" }
  ```
* **Success Response:** `201` · `{ "id": 11 }`
* **Error Response:**
  * `400` · `{ "erro": "Indique um preço válido (número, em euros)." }` (ou modelo / estado em falta)
  * `400` · `{ "erro": "Escolha uma categoria que exista na base de dados." }`
* **Sample Call:** `curl -X POST http://localhost:3000/api/dispositivos -H "Authorization: Bearer $TOKEN" -H "Content-Type: application/json" -d '{"modelo":"PlayStation 5","categoria":"Consolas","estado":"bom","precoDia":18}'`

---

### As minhas reservas

Reservas em que o utilizador é quem aluga ou o dono do aparelho.

* **URL:** `/api/reservas`
* **Method:** `GET`
* **URL Params:** nenhum (precisa de sessão)
* **Data Params:** nenhum
* **Success Response:** `200` (o campo `dispositivo` tem o mesmo formato da lista de aparelhos; aqui está resumido)
  ```json
  [{ "id": 4, "dispositivo": { "id": 4, "nome": "Canon EOS 250D" }, "souArrendatario": false,
     "outraPessoa": "Paula Antunes", "inicioDia": 2, "dias": 4, "estado": "Confirmada",
     "codigo": "0a7c3e9b...", "codigoDevolucao": "1b8d4f0c...",
     "estadoLevantamento": null, "estadoDevolucao": null }]
  ```
* **Error Response:** `401` · `{ "erro": "Inicie sessão." }`
* **Sample Call:** `curl http://localhost:3000/api/reservas -H "Authorization: Bearer $TOKEN"`

---

### Pedir reserva

* **URL:** `/api/reservas`
* **Method:** `POST`
* **URL Params:** nenhum (precisa de sessão)
* **Data Params:** `dispositivoId`, `inicioDia` (0 = hoje), `dias` (1 a 21)
  ```json
  { "dispositivoId": 2, "inicioDia": 3, "dias": 2 }
  ```
* **Success Response:** `201` · `{ "id": 7 }` (a reserva fica `pendente`)
* **Error Response:**
  * `400` · `{ "erro": "Não pode reservar um aparelho seu." }`
  * `409` · `{ "erro": "Há dias ocupados nesse intervalo. Escolha outras datas." }`
* **Sample Call:** `curl -X POST http://localhost:3000/api/reservas -H "Authorization: Bearer $TOKEN" -H "Content-Type: application/json" -d '{"dispositivoId":2,"inicioDia":3,"dias":2}'`
* **Notes:** o servidor calcula o preço total e cria os dois códigos do QR Code (levantamento e devolução).

---

### Cancelar, aceitar e recusar pedido

* **URL:** `/api/reservas/:id/cancelar` · `/api/reservas/:id/aceitar` · `/api/reservas/:id/recusar`
* **Method:** `POST`
* **URL Params:** `id` – número da reserva
* **Data Params:** nenhum
* **Success Response:** `200` · `{ "ok": true }`
* **Error Response:**
  * `404` · `{ "erro": "Reserva não encontrada." }`
  * `403` · `{ "erro": "Esta reserva não é sua." }`
  * `409` · `{ "erro": "Só o proprietário pode aceitar um pedido pendente." }`
* **Sample Call:** `curl -X POST http://localhost:3000/api/reservas/5/aceitar -H "Authorization: Bearer $TOKEN"`
* **Notes:** só quem aluga pode cancelar; só o dono pode aceitar ou recusar; em todos os casos o pedido tem de estar `pendente`.

---

### Confirmar entrega e devolução

* **URL:** `/api/reservas/:id/levantamento` · `/api/reservas/:id/devolucao`
* **Method:** `POST`
* **URL Params:** `id` – número da reserva
* **Data Params:** `codigo` (o código lido no QR Code) e `estado` (estado do aparelho)
  ```json
  { "codigo": "0a7c3e9b5d1f8264a0c6e2b4d8f1a395", "estado": "Bom estado, com objetiva" }
  ```
* **Success Response:** `200` · `{ "ok": true }`
* **Error Response:**
  * `400` · `{ "erro": "Código inválido. Confirme com o arrendatário." }`
  * `409` · `{ "erro": "A entrega só pode ser confirmada numa reserva aceite." }`
* **Sample Call:** `curl -X POST http://localhost:3000/api/reservas/4/levantamento -H "Authorization: Bearer $TOKEN" -H "Content-Type: application/json" -d '{"codigo":"0a7c3e9b5d1f8264a0c6e2b4d8f1a395","estado":"Bom estado"}'`
* **Notes:** só o dono confirma. A entrega muda a reserva de `confirmada` para `em_curso`; a devolução de `em_curso` para `concluida`.

<div style="page-break-before:always"></div>

## Anexo B – Dicionário de Dados (v1)

Descrição das tabelas da base de dados `share_it` (MySQL).

![Modelo Entidade-Relação](imagens/modelo_er.png)

### Relações

* Um **utilizador** pode publicar vários **dispositivos** e fazer várias **reservas**.
* Uma **categoria** agrupa vários **dispositivos**.
* Um **dispositivo** pode ter várias **fotografias**, várias **disponibilidades** e várias **reservas**.
* A reserva guarda só quem aluga. O dono descobre-se pelo dispositivo, para não repetir dados.

### utilizador

| Coluna | Tipo | Obrigatória | Descrição |
|---|---|---|---|
| `id` | INT (PK) | Sim | Número do utilizador |
| `nome` | VARCHAR(60) | Sim | Nome |
| `email` | VARCHAR(60), único | Sim | Email usado no login |
| `palavra_passe_hash` | VARCHAR(100) | Sim | Palavra-passe cifrada com bcrypt |
| `localizacao_aproximada` | VARCHAR(60) | Não | Zona onde vive (ex.: Lisboa) |

### categoria

| Coluna | Tipo | Obrigatória | Descrição |
|---|---|---|---|
| `id` | INT (PK) | Sim | Número da categoria |
| `nome` | VARCHAR(40) | Sim | Nome (ex.: Câmaras) |

### dispositivo

| Coluna | Tipo | Obrigatória | Descrição |
|---|---|---|---|
| `id` | INT (PK) | Sim | Número do dispositivo |
| `marca` | VARCHAR(40) | Sim | Marca (ex.: Canon) |
| `modelo` | VARCHAR(60) | Sim | Modelo (ex.: EOS 250D) |
| `descricao` | VARCHAR(255) | Não | Acessórios e notas |
| `estado` | VARCHAR(20) | Sim | `novo`, `muito bom`, `bom` ou `usado` |
| `preco_dia` | DECIMAL(6,2) | Sim | Preço por dia, em euros |
| `localizacao_aproximada` | VARCHAR(60) | Não | Zona mostrada aos outros utilizadores |
| `morada_levantamento` | VARCHAR(100) | Não | Morada exata (não aparece na lista pública) |
| `utilizador_id` | INT (FK) | Sim | Dono |
| `categoria_id` | INT (FK) | Sim | Categoria |

### fotografia

| Coluna | Tipo | Obrigatória | Descrição |
|---|---|---|---|
| `id` | INT (PK) | Sim | Número da fotografia |
| `url` | VARCHAR(200) | Sim | Caminho da imagem no servidor |
| `ordem` | INT | Sim | Ordem de apresentação (1 = principal) |
| `dispositivo_id` | INT (FK) | Sim | Dispositivo |

### disponibilidade

Períodos em que o dono deixa alugar o dispositivo.

| Coluna | Tipo | Obrigatória | Descrição |
|---|---|---|---|
| `id` | INT (PK) | Sim | Número do período |
| `data_inicio` | DATE | Sim | Primeiro dia disponível |
| `data_fim` | DATE | Sim | Último dia disponível |
| `dispositivo_id` | INT (FK) | Sim | Dispositivo |

### reserva

| Coluna | Tipo | Obrigatória | Descrição |
|---|---|---|---|
| `id` | INT (PK) | Sim | Número da reserva |
| `estado` | VARCHAR(20) | Sim | `pendente`, `confirmada`, `em_curso`, `concluida`, `cancelada` ou `recusada` |
| `preco_total` | DECIMAL(8,2) | Sim | Valor total, calculado pelo servidor |
| `data_inicio` | DATE | Sim | Dia do levantamento |
| `data_fim` | DATE | Sim | Dia da devolução |
| `token_levantamento` | VARCHAR(64), único | Sim | Código do QR Code de levantamento |
| `token_devolucao` | VARCHAR(64), único | Sim | Código do QR Code de devolução |
| `estado_ao_levantar` | VARCHAR(255) | Não | Estado do aparelho na entrega |
| `estado_ao_devolver` | VARCHAR(255) | Não | Estado do aparelho na devolução |
| `utilizador_id` | INT (FK) | Sim | Quem aluga |
| `dispositivo_id` | INT (FK) | Sim | Dispositivo reservado |

**Ciclo de uma reserva:** `pendente` → `confirmada` (o dono aceita) → `em_curso` (entrega com QR Code) → `concluida` (devolução com QR Code). Um pedido pendente pode ainda ficar `cancelada` (por quem aluga) ou `recusada` (pelo dono).

### Regras importantes

* O email e os dois códigos de cada reserva não se podem repetir (`UNIQUE`).
* Não se pode apagar um registo que ainda tenha dados ligados (chaves estrangeiras com `NO ACTION`).
* A API garante as restantes regras: o dono não reserva o próprio aparelho, as reservas não se sobrepõem e têm de estar dentro de uma disponibilidade, e só o código certo confirma a entrega e a devolução.

<div style="page-break-before:always"></div>

## Anexo C – Guia de Dados (v1)

Descrição dos dados de exemplo do `populate.sql`. São todos inventados.

### Como usar

1. No MySQL Workbench, correr o `create.sql` e depois o `populate.sql`.
2. Arrancar a API (`cd backend && npm start`).
3. Entrar na app com um dos emails abaixo e a palavra-passe **`123456`**.

### Quantos registos há

| Tabela | Registos |
|---|---|
| categoria | 6 (Smartphones, Portáteis, Câmaras, Drones, Consolas, Tablets) |
| utilizador | 6 |
| dispositivo | 10 |
| fotografia | 14 |
| disponibilidade | 11 |
| reserva | 6 |

### Utilizadores

| Nome | Email | Zona |
|---|---|---|
| Joaquim Pires Lopes | `jpl@gmail.com` | Lisboa |
| Ana Maria Fonseca | `ana@sapo.pt` | Setúbal |
| Paula Antunes | `paula.antunes@gmail.com` | Lisboa |
| Rui Manuel Silva | `rms@gmail.com` | Cascais |
| Cristina Fernandes Lopes | `cfl@yahoo.com` | Almada |
| Miguel Pinto Leite | `mpl@zmail.com` | (sem zona) |

### Dispositivos

| Dispositivo | Categoria | €/dia | Zona | Dono |
|---|---|---|---|---|
| Apple iPhone 13 | Smartphones | 15 | Lisboa | Joaquim |
| Samsung Galaxy S22 | Smartphones | 12 | Setúbal | Ana |
| Dell XPS 13 | Portáteis | 20 | Lisboa | Paula |
| Canon EOS 250D | Câmaras | 25 | Lisboa | Joaquim |
| Sony A7 III | Câmaras | 40 | Cascais | Rui |
| DJI Mini 3 | Drones | 35 | Almada | Cristina |
| Sony PlayStation 5 | Consolas | 18 | Setúbal | Ana |
| Apple iPad Air | Tablets | 14 | (sem zona) | Miguel |
| Apple MacBook Air M1 | Portáteis | 22 | Lisboa | Paula |
| GoPro Hero 10 | Câmaras | 15 | Cascais | Rui |

Cada dispositivo tem entre 1 e 3 fotografias e pelo menos um período de disponibilidade entre outubro de 2026 e fevereiro de 2027. A Canon tem dois períodos; o iPad só estava disponível em outubro, por isso já não pode ser reservado.

### Reservas

Há uma reserva em cada estado, para testar todos os casos:

| Dispositivo | Quem aluga | Datas | Total | Estado | Para testar |
|---|---|---|---|---|---|
| iPhone 13 | Ana | 05/10 – 07/10 | 30 € | concluída | Reserva terminada sem problemas |
| Dell XPS 13 | Cristina | 20/10 – 25/10 | 100 € | concluída | Devolução com um risco registado |
| DJI Mini 3 | Joaquim | 30/10 – 02/11 | 105 € | em curso | Aparelho ainda por devolver (atrasado) |
| Canon EOS 250D | Paula | 10/11 – 13/11 | 75 € | confirmada | Levantamento com QR Code |
| PlayStation 5 | Miguel | 20/11 – 22/11 | 36 € | pendente | Aceitar ou recusar um pedido |
| iPad Air | Rui | 01/10 – 03/10 | 28 € | cancelada | Pedido cancelado |

**Nota:** nestes dados o preço total conta noites (iPhone: 15 € x 2 = 30 €), mas a API conta dias (seria 15 € x 3 = 45 €). Temos de escolher uma das regras.
