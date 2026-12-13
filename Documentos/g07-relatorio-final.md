![Universidade Europeia · IADE](imagens/logo_ue_iade.jpg)

# Share IT

**Aplicação móvel de arrendamento de dispositivos eletrónicos entre pessoas**

**Relatório Final (3.ª entrega)** · Projeto Mobile · Licenciatura em Engenharia Informática · 3.º semestre · 2026-2027

Universidade Europeia · IADE – Faculdade de Design, Tecnologia e Comunicação

**Grupo g07:** Augusto Mendes (20252082) · Bernardo Bravo (20251740) · Denzel Antunes (20251702) · Guilherme Rodrigues (20251680)

**Repositório:** https://github.com/Edthegreat100/share_it

<!-- corpo -->

## 1. Identificação

| | |
|---|---|
| Universidade | Universidade Europeia |
| Faculdade | IADE – Faculdade de Design, Tecnologia e Comunicação |
| Curso | Licenciatura em Engenharia Informática, 3.º semestre, 2026-2027 |
| Projeto | Share IT – aluguer de aparelhos eletrónicos entre pessoas |
| Grupo g07 | Augusto Mendes (20252082) · Bernardo Bravo (20251740) · Denzel Antunes (20251702) · Guilherme Rodrigues (20251680) |
| Repositório | https://github.com/Edthegreat100/share_it |
| Entrega | 3.ª entrega (versão final), dezembro de 2026 |

Este relatório fecha o trabalho descrito na Proposta v1 (1.ª entrega) e no Relatório Intermédio (2.ª entrega). Apresenta a solução final, as versões atualizadas da documentação técnica e a auto-avaliação do que foi feito face à proposta inicial.

**Palavras-chave:** economia partilhada; aluguer de aparelhos; aplicação móvel; Flutter; REST; MySQL; QR Code; usabilidade.

## 2. Contribuição dos elementos do grupo

*Tabela 1 – Contribuição de cada elemento por tarefa principal (cada linha soma 100%)*

| Tarefa principal | Augusto Mendes | Bernardo Bravo | Denzel Antunes | Guilherme Rodrigues |
|---|---|---|---|---|
| Gestão do projeto e relatórios | 22% | 30% | 24% | 24% |
| Pesquisa com utilizadores, personas e Style Guide | 22% | 20% | 33% | 25% |
| Design de interface e testes de usabilidade | 22% | 18% | 32% | 28% |
| Base de dados (modelo ER, SQL, relatório de BD) | 32% | 15% | 15% | 38% |
| API REST em Node.js e documentação REST | 22% | 34% | 14% | 30% |
| App móvel em Flutter | 34% | 20% | 26% | 20% |
| Manual do utilizador e arquivo documental | 24% | 28% | 21% | 27% |

## 3. A aplicação e o problema

O Share IT é uma app onde as pessoas alugam, por poucos dias, aparelhos eletrónicos de outros utilizadores: consolas, câmaras, drones, portáteis, tablets ou colunas.

**Problema.** Comprar um aparelho caro para o usar poucas vezes não compensa, e muitos aparelhos passam semanas parados em casa. Hoje estes empréstimos fazem-se em grupos de redes sociais ou em sites de anúncios, sem calendário de datas livres, sem garantia de devolução e sem registo do estado do aparelho. No questionário da Fase 1 de Interfaces e Usabilidade, 5 em 6 pessoas precisaram de um aparelho por poucos dias no último ano; no teste de usabilidade da Fase 2, foram 6 em 8.

**Solução.** Uma app que junta num só sítio a pesquisa de aparelhos perto de nós (lista, grelha ou mapa), a reserva por calendário, a aceitação do pedido pelo dono e a entrega e devolução confirmadas com QR Code, com o estado do aparelho registado nos dois momentos. Depois do aluguer, quem alugou avalia o aparelho.

## 4. Objetivos e motivação

**Motivação.** Usar mais tempo os aparelhos que já existem e comprar menos aparelhos novos. Em 2022 produziram-se 62 milhões de toneladas de lixo eletrónico, mais 82% do que em 2010, e só cerca de 22% foi reciclado de forma oficial (ITU e UNITAR, 2024). A segunda motivação é a confiança: na pesquisa da Fase 1, os maiores receios foram estragar o aparelho (4/6) e não haver prova do estado (4/6); no teste da Fase 2, o estado do aparelho e os danos voltaram a ser a preocupação mais referida (5/8).

**Objetivos do trabalho realizado:**

1. Fazer uma app em Flutter, organizada em MVC, ligada a uma API REST em Node.js e a uma base de dados MySQL.
2. Permitir publicar, procurar, reservar, levantar, devolver e avaliar aparelhos.
3. Dar confiança às duas partes com QR Codes validados pelo servidor e o registo do estado do aparelho.
4. Cumprir o RGPD e usar apenas dados fictícios.
5. Testar a interface com utilizadores e definir as correções a fazer.

## 5. Público-alvo

| Segmento | Quem é | Necessidade principal |
|---|---|---|
| Quem aluga | Estudantes e jovens (18–35 anos), famílias, pequenos criadores de conteúdo | Usar um aparelho por pouco tempo sem o comprar |
| Quem publica | Pessoas com aparelhos parados em casa | Ganhar algum dinheiro com os aparelhos, em segurança |
| Eventos e viagens | Quem organiza uma festa, apresentação ou viagem | Ecrã, projetor, coluna ou tablet durante 1 a 3 dias |

As personas finais são o Lukati (20 anos, aluga), o Miguel (34 anos, publica) e o Rui (38 anos, desconfiado). A base de dados usa ainda as sete personas do Relatório de BD.

## 6. Pesquisa de mercado

*Tabela 2 – Aplicações semelhantes*

| Aplicação | Modelo | Em Portugal? | Diferença para o Share IT |
|---|---|---|---|
| Grover | Empresa que aluga o seu stock de tecnologia por meses | Não | Não há aluguer entre pessoas; contratos mensais |
| Hygglo (antigo Fat Llama) | Aluguer de objetos entre pessoas | Não | Generalista e indisponível em Portugal |
| Shar | Aluguer entre pessoas, com caução | Sim | Generalista (roupa, ferramentas, desporto, eletrónica) |
| Alluga | Aluguer de objetos entre vizinhos | Sim | Generalista |
| OLX / CustoJusto | Anúncios de compra e venda | Sim | Sem calendário, reservas nem confirmação da entrega |

O Share IT foca-se só em aparelhos eletrónicos e junta na mesma app a pesquisa por proximidade, o calendário, a confirmação com QR Code, o registo do estado e as avaliações.

## 7. Solução implementada

### 7.1 Descrição genérica

A solução tem três camadas (Figura 1). A **app** em Flutter nunca fala diretamente com a base de dados: pede tudo à **API REST** em Node.js, que valida cada pedido, aplica as regras de negócio e lê ou grava na **base de dados** MySQL. As duas primeiras camadas seguem MVC. Na app, os ecrãs só falam com os controladores, e só estes usam o `ApiClient`, a base local SQLite e as preferências. No servidor, cada pedido passa por rota → controller → model (SQL) → view (JSON).

![Figura 1 – Arquitetura final da solução](imagens/arquitetura_final.png)

Cada reserva tem dois códigos aleatórios criados pelo servidor, um para o levantamento e outro para a devolução. A app desenha-os como QR Code; o dono lê-os com a câmara (ou escreve o código manual) e a API só aceita o código certo daquela reserva. Os estados da reserva e a condição do aparelho ficam guardados como histórico, com data e hora.

A app tem uma entrada (boas-vindas, iniciar sessão, criar conta com consentimento RGPD e recuperar a palavra-passe) e quatro separadores: **Explorar**, **Os meus aparelhos**, **Reservas** e **Perfil** (Figura 2).

![Figura 2 – Ecrãs da app: Explorar, Detalhe e calendário, Mostrar código e Registar o estado](imagens/ecras_finais.png)

### 7.2 Enquadramento nas unidades curriculares

*Tabela 3 – Contributo de cada unidade curricular*

| Unidade curricular | O que foi feito |
|---|---|
| Programação de Dispositivos Móveis | App em Flutter (MVC) com 21 ecrãs; API REST em Node.js com 24 endpoints; QR Code, câmara, GPS e fotografias; persistência local com SQLite e `shared_preferences`; documentação REST |
| Bases de Dados | Modelo ER com 11 tabelas; `create.sql`, `populate.sql` e `queries.sql`; Relatório de BD; dicionário e guia de dados |
| Interfaces e Usabilidade | Fase 1: questionário, personas, avaliação heurística e Style Guide. Fase 2: arquitetura de informação, user task flow, 16 ecrãs anotados e teste de usabilidade com 8 participantes |
| Redes e Comunicação de Dados | Arquitetura cliente-servidor com HTTP e JSON; sessão com JWT; validação dos códigos do QR Code no servidor; app no telemóvel ligada à API pela rede local |
| Matemática Discreta | O preço sugerido usa a média dos preços da categoria. O método de Monte Carlo não foi implementado (ver secção 9) |
| Projeto Mobile | Relatórios, GitHub e GitHub Projects, planeamento e arquivo documental |

### 7.3 Requisitos técnicos finais

*Tabela 4 – Requisitos funcionais da Proposta v1 e estado final*

| ID | Requisito | Estado final |
|---|---|---|
| RF01 | Registar, entrar e sair | Feito, com recuperação da palavra-passe |
| RF02 | Ver e editar o perfil e apagar a conta | Feito |
| RF03 | Publicar, editar e apagar aparelhos, com fotografias | Feito (até 5 fotografias, galeria ou câmara) |
| RF04 | Procurar por texto, categoria e distância e ver no mapa | Feito (mapa OpenStreetMap; distância pela zona aproximada) |
| RF05 | Reservar em datas livres | Feito |
| RF06 | Aceitar, recusar e cancelar pedidos | Feito |
| RF07 | Entrega e devolução com QR Code e registo do estado | Feito |
| RF08 | Sugerir preço com Monte Carlo | Não feito: média da categoria |

**Requisitos não funcionais:** a app é multiplataforma (Flutter), as palavras-passe são guardadas com bcrypt e a sessão usa JWT válido 7 dias. Os dados são fictícios e o utilizador pode apagar a conta e os dados. A comunicação com a API é feita por HTTP na rede local (sem HTTPS) e o tempo de resposta não foi medido.

**Requisitos técnicos:** telemóvel Android ou iOS com ligação à rede, câmara (QR Code e fotografias) e GPS (centrar o mapa e sugerir a zona); computador com Node.js e MySQL 5.7 ou 8. No telemóvel, a app arranca com o endereço da API (`--dart-define=API_BASE=http://<IP do computador>:3000`).

### 7.4 Tecnologias utilizadas

*Tabela 5 – Tecnologias*

| Camada | Tecnologias |
|---|---|
| App | Flutter e Dart; `http`; `flutter_map` e `latlong2` (OpenStreetMap); `geolocator` (GPS); `qr_flutter` e `mobile_scanner` (QR Code); `image_picker` (fotografias); `sqflite` e `shared_preferences` (dados no telemóvel) |
| API | Node.js, Express, `mysql2`, `jsonwebtoken` (JWT), `bcryptjs`, `dotenv`, `cors` |
| Base de dados | MySQL (MySQL Workbench) |
| Gestão e design | Git, GitHub, GitHub Projects, Figma, Google Forms, Visual Studio Code e Android Studio |

### 7.5 Casos de utilização (versão atualizada)

Aos três casos da proposta juntaram-se dois, que correspondem a funcionalidades acrescentadas. A descrição passo a passo está em `Documentos/Casos_de_Utilizacao.md` e os guiões de teste em `Documentos/Personas_e_Guioes.md`.

*Tabela 6 – Casos de utilização finais*

| Caso | Ator | Resumo |
|---|---|---|
| UC1 – Alugar um aparelho (core) | Quem aluga | Procura (lista, grelha ou mapa), escolhe datas livres, pede a reserva; o dono aceita; no levantamento o dono lê o QR Code e regista o estado |
| UC2 – Publicar um aparelho | Dono | Marca, modelo, categoria, estado, descrição, até 5 fotografias, preço sugerido e zona; pode guardar rascunho, editar e remover |
| UC3 – Devolver o aparelho | Quem aluga e dono | O QR Code de devolução é lido, o estado é registado e a reserva fica concluída |
| UC4 – Avaliar um aparelho | Quem alugou | Depois de a reserva estar concluída, dá 1 a 5 estrelas e um comentário |
| UC5 – Recuperar a palavra-passe | Utilizador sem sessão | Pede um código de 6 números (válido 15 minutos) e escolhe a nova palavra-passe |

### 7.6 Diagrama de classes (versão atualizada)

O diagrama segue o modelo da base de dados. Face à 2.ª entrega, a condição do dispositivo e o estado da reserva passaram a ser classes com histórico (`DispCondicao` e `ReservaEstado`) e entrou a classe `Rating`. A descrição de cada classe e as classes da app por camada MVC estão em `Documentos/Diagrama_de_Classes.md`.

![Figura 3 – Diagrama de classes](imagens/diagrama_classes.png)

### 7.7 Dicionário de Dados (versão atualizada)

A base `share_it` passou de 6 para 11 tabelas: `utilizador`, `categoria`, `dispositivo`, `fotografia`, `disponibilidade`, `condicao` e `dispcondicao` (histórico da condição de cada aparelho), `reserva`, `estado` e `reservaestado` (histórico dos estados de cada reserva) e `rating` (avaliações). Todas as colunas têm o prefixo da tabela (ex.: `uti_` em `utilizador`) e as chaves estrangeiras seguem o formato `xxx_yyy_id`. A descrição de cada coluna está em `Documentos/Dicionario_de_Dados.md` e no Relatório de BD.

![Figura 4 – Modelo Entidade-Relação](imagens/modelo_er_relatorio.jpg)

### 7.8 Guia de Dados (versão atualizada)

O `populate.sql` tem os dados do Guia de Dados do Relatório de BD: 7 personas com padrões de utilização diferentes, 5 categorias, 11 dispositivos e 23 reservas de setembro a dezembro de 2026 (18 concluídas e avaliadas, 3 confirmadas, 1 pendente e 1 cancelada). Nos guiões de teste, o Lukati usa a conta da Ana Lukati, o Miguel a do Bruno Baya (dono da PlayStation 5) e o Rui a do Álvaro Bravo. O preço total conta dias, com o primeiro e o último incluídos. O guia completo está em `Documentos/Guia_de_Dados.md`.

### 7.9 Documentação REST e Manual do utilizador

* **Documentação REST (versão atualizada):** `Documentos/API_REST.md`, no formato *Documenting your API* (Bocoup). Documenta os 24 endpoints, o formato dos erros e os exemplos de pedidos e respostas.
* **Manual do utilizador:** `Documentos/Manual_do_Utilizador.md`, com os passos de cada tarefa, imagens dos ecrãs e uma tabela de problemas frequentes.
* **Onde estão:** pasta `Documentos` do repositório https://github.com/Edthegreat100/share_it

### 7.10 Testes

**Teste de usabilidade.** Feito no âmbito de Interfaces e Usabilidade (Fase 2), sobre a app em Flutter, com 8 participantes, três tarefas (alugar, publicar, entregar e devolver), walkthrough, Think Aloud, screen recording em 3 sessões e questionário pós-tarefa. As três sessões gravadas estão no YouTube: [Entrevista 1](https://youtu.be/2xLuWgGiMO4), [Entrevista 2](https://youtu.be/pSaqDL4Di7Q) e [Entrevista 3](https://youtu.be/zNHjlUoSfAU).

*Tabela 7 – Principais resultados do teste de usabilidade (n = 8)*

| Indicador | Resultado |
|---|---|
| Tarefas concluídas sem ajuda | 22 de 24 (91,7%): Alugar 8/8, Publicar 8/8, Entregar e devolver 6/8 |
| Média mais alta (1 a 5) | Encontrar o aparelho: 4,63 |
| Médias mais baixas | Segurança ao publicar e confiança no registo do estado: 3,75 |
| Intenção de uso | 4/8 usariam e 4/8 talvez; ninguém respondeu «não» |
| Problemas de severidade alta | U02 (5/8 não saberiam o que fazer se o QR Code falhasse) e U03 (papéis pouco claros na entrega) |

Os refinamentos v2 (código manual em destaque, «Enviar pedido», painel do que é partilhado e cartão do arrendatário) ficaram feitos no protótipo do Figma. Na app em Flutter, o código manual já aparece por baixo do QR Code, mas os restantes refinamentos ainda não foram passados para o código.

**Testes técnicos.** O `populate.sql` tem reservas pendentes, confirmadas, concluídas e canceladas; os estados «A decorrer» e «Recusada» testam-se seguindo os guiões. O script `backend/scripts/check-api.js` percorre o fluxo principal da API (login, catálogo, reservas, registo e apagamento de conta) e `test/local_models_test.dart` testa a conversão dos favoritos e rascunhos guardados no SQLite.

## 8. Planeamento e calendarização final

![Figura 5 – Gráfico de Gantt final](imagens/gantt_final.png)

As linhas verticais marcam as três entregas. Depois da 2.ª entrega, o trabalho concentrou-se na versão final da app, na nova versão da base de dados e no design de interface e teste de usabilidade. A tarefa de Matemática Discreta (Monte Carlo) não foi feita. O poster, o vídeo e a apresentação final ficam para a última semana de aulas. A distribuição do trabalho por elemento está na Tabela 1; os responsáveis por área mantiveram-se os da Proposta v1 (secção 9.2).

## 9. Auto-avaliação da implementação do projeto

Comparámos o resultado final com a Proposta v1. A Tabela 8 resume o que foi feito, o que foi alterado, o que se fez a mais e o que ficou por fazer.

*Tabela 8 – Proposta v1 face ao resultado final*

| Previsto na Proposta v1 | Resultado | Comentário |
|---|---|---|
| App Flutter + API Node.js + MySQL, em MVC | Feito | As três camadas estão ligadas; a app corre no telemóvel com o endereço da API na rede local (README) |
| Publicar, procurar, reservar, levantar e devolver (RF01–RF07) | Feito | Ver Tabela 4 |
| QR Code lido com a câmara | Feito | Com código manual como alternativa, se a câmara falhar |
| Mapa e GPS | Feito, alterado | Mapa real (OpenStreetMap). O GPS só centra o mapa e sugere a zona; a posição não é enviada ao servidor e a distância é calculada pela zona aproximada (RGPD) |
| Sugestão de preço com Monte Carlo (RF08, Matemática Discreta) | Não feito | Considerámos mais lógico sugerir a média dos preços da categoria |
| Morada exata só depois de o pedido ser aceite | Não feito | A coluna existe na base de dados, mas a API ainda não envia a morada; a app mostra só a zona aproximada |
| Avaliações (extra) | Feito | Tabela `rating`, média e opiniões no anúncio (UC4) |
| Pagamento simulado com caução (extra) | Não feito | Era um extra «se houver tempo» no Project Charter; demos prioridade ao essencial |
| Notificações (extra) | Não feito | Só existe a preferência «Receber notificações», guardada no telemóvel |
| Perfil verificado | Não feito | O campo existe na API, mas tem sempre o valor «falso» |
| Comunicação por HTTPS (RNF02) | Parcial | Palavras-passe com bcrypt e sessão com JWT; a API corre em HTTP na rede local |
| Testes com utilizadores | Feito, alterado | 8 participantes, sobre a app em Flutter |

**Feito a mais ou alterado face à proposta:**

* Recuperação da palavra-passe com código de 6 números (UC5); o email é simulado e o código aparece no terminal da API.
* Favoritos e rascunhos de anúncios guardados no telemóvel (SQLite) e preferências com `shared_preferences`.
* Editar o perfil, ecrãs de Privacidade e dados e de Ajuda, vista em grelha no Explorar.
* Base de dados com histórico do estado das reservas e da condição dos aparelhos (de 6 para 11 tabelas).
* Estado `recusada` e estados renomeados (`confirmada` e `em_curso` em vez de «aceite» e «ativa»).

**Balanço.** As funcionalidades essenciais da proposta estão implementadas e a app faz o ciclo completo de um aluguer, do pedido à avaliação. O ponto mais fraco é Matemática Discreta, porque o Monte Carlo não entrou na app. Também ficaram por fazer a morada após aceitação, o perfil verificado e os extras de caução e notificações, e os refinamentos v2 do teste de usabilidade ainda não estão no código.

## 10. Conclusão

O Share IT cumpriu o objetivo principal: uma app em Flutter, ligada a uma API REST e a uma base de dados MySQL, que permite publicar, procurar, reservar, levantar, devolver e avaliar aparelhos eletrónicos entre pessoas. O QR Code validado pelo servidor e o histórico do estado do aparelho respondem ao receio principal identificado na pesquisa: a falta de confiança entre desconhecidos.

O teste de usabilidade mostrou que procurar, reservar e publicar são fáceis (22 de 24 tarefas sem ajuda) e que as dúvidas aparecem nos momentos de compromisso. Como trabalho futuro, ficam os pontos não feitos da secção 9 e uma segunda ronda de testes sobre a app em Flutter.

## 11. Bibliografia

* Bocoup. (s.d.). *Documenting your API*. https://bocoup.com/blog/documenting-your-api
* Documentação de Flutter (https://docs.flutter.dev), Node.js (https://nodejs.org), Express (https://expressjs.com) e MySQL (https://dev.mysql.com/doc).
* Pacotes Dart `flutter_map`, `geolocator`, `qr_flutter`, `mobile_scanner`, `image_picker`, `sqflite` e `shared_preferences` (https://pub.dev); mapas do OpenStreetMap (https://www.openstreetmap.org/copyright).
* Grupo g07. (2026). *Share IT – Proposta Inicial (v1)*, *Relatório Intermédio*, *Relatório UX da Fase 1*, *Mobile Style Guide*, *Relatório UX da Fase 2* e *Relatório do Projeto de Bases de Dados*. Universidade Europeia, IADE.
* ITU; UNITAR. (2024). *Global E-waste Monitor 2024*.
* Regulamento (UE) 2016/679 (Regulamento Geral sobre a Proteção de Dados).
* Anthropic. (2026). *Claude* [Modelo de linguagem de grande escala]. https://claude.ai (Nota: apoio na organização e redação de partes da documentação; o conteúdo foi revisto pelo grupo.)
