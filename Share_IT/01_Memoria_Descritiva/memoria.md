# Memória Descritiva — Share IT

> Versão final (3.ª entrega). Relatório final: [`Documentos/g07-relatorio-final.pdf`](../../Documentos/g07-relatorio-final.pdf).

## a. Identificação

| | |
|---|---|
| **Nome do projeto** | Share IT |
| **Ano letivo** | 2026/2027 |
| **Semestre** | 3.º semestre |
| **Unidades curriculares** | Projeto de Desenvolvimento Móvel; Programação de Dispositivos Móveis; Bases de Dados; Interfaces e Usabilidade; Redes e Comunicações de Dados; Matemática Discreta |
| **Docentes** | Fabio Guilherme; João Pedro Duarte Barros Monge; Miguel Boavida; Paula Neves; Nathan Campos; Pedro Rosa; André da Cunha Torcato; Ricardo Manuel Freitas de Sousa |
| **Grupo** | g07 — Augusto Mendes (20252082), Bernardo Bravo (20251740), Denzel Antunes (20251702), Guilherme Rodrigues (20251680) |
| **Instituição** | Universidade Europeia · IADE – Faculdade de Design, Tecnologia e Comunicação · Licenciatura em Engenharia Informática |
| **Repositório** | https://github.com/Edthegreat100/share_it |

## b. Resumo

Muitas pessoas têm em casa aparelhos eletrónicos que usam poucas vezes por ano: uma câmara fotográfica, um drone, uma consola, um portátil. Ao mesmo tempo, outras pessoas precisam desses aparelhos durante poucos dias, para uma viagem, um trabalho académico ou uma festa, e a única alternativa é comprar ou recorrer a lojas de aluguer caras. O Share IT liga estas duas necessidades através de uma aplicação móvel de aluguer de aparelhos eletrónicos entre pessoas.

Na app, o arrendatário pesquisa aparelhos por texto, categoria e distância, numa lista, numa grelha ou num mapa, e vê para cada um as fotografias, a descrição, a condição, o dono, as opiniões de quem já alugou e um calendário com os dias livres e ocupados. Ao escolher o primeiro e o último dia, a app calcula o preço total e envia o pedido ao dono, que o aceita ou recusa. Quem tem aparelhos parados publica-os com um formulário curto, com até cinco fotografias e um preço sugerido a partir da média da categoria, e pode guardar rascunhos, editar e remover anúncios.

O momento mais sensível de um aluguer entre desconhecidos é a entrega. Cada reserva tem dois códigos aleatórios gerados pelo servidor, um para o levantamento e outro para a devolução. O arrendatário mostra o código como QR Code e o dono lê-o com a câmara do telemóvel, ou escreve o código manual, e regista a condição do aparelho. A API só aceita o código daquela reserva, e a condição registada na entrega e na devolução fica guardada como prova para as duas partes. No fim, quem alugou avalia o aparelho.

A solução tem três camadas: uma app em Flutter organizada em MVC, que guarda favoritos, rascunhos e preferências no telemóvel; uma API REST em Node.js com Express, responsável pela sessão com JWT e pelas regras de negócio; e uma base de dados MySQL com onze tabelas, que guarda o histórico dos estados das reservas e da condição dos aparelhos.

O projeto cumpre o RGPD: os utilizadores dão consentimento no registo, os outros só veem a zona aproximada, a posição do GPS não é enviada ao servidor, as palavras-passe são guardadas com bcrypt e é possível apagar a conta e todos os dados. A interface foi testada com oito participantes, que concluíram 22 das 24 tarefas sem ajuda. Os dados usados no desenvolvimento são fictícios.

## c. Contexto

### i. Problema abordado

Comprar um aparelho caro para usar poucas vezes não compensa e muitos aparelhos passam semanas parados. Hoje estes empréstimos fazem-se em grupos de redes sociais ou em sites de anúncios gerais, sem calendário de datas livres, garantia de devolução, registo do estado do aparelho nem confiança entre as pessoas. No questionário da Fase 1 (6 participantes), 5/6 precisaram de um aparelho por poucos dias nos últimos 12 meses e, desses, 2 compraram-no e 1 desistiu.

### ii. Motivação

* Reduzir compras desnecessárias e o lixo eletrónico: em 2022 produziram-se 62 milhões de toneladas, mais 82% do que em 2010, e só cerca de 22% foi reciclado de forma oficial (ITU e UNITAR, 2024).
* Permitir que estudantes e jovens usem tecnologia cara sem a ter de comprar.
* Dar aos donos uma forma simples de rentabilizar equipamento parado.
* Resolver a falta de confiança entre desconhecidos: os maiores receios na pesquisa foram estragar o aparelho (4/6) e não haver prova do estado (4/6); o que mais confiança daria foi o perfil verificado (5/6) e a confirmação com QR Code (5/6).

### iii. Objetivos

1. Permitir pesquisar aparelhos perto do utilizador e reservá-los por calendário.
2. Permitir publicar aparelhos e gerir os pedidos recebidos.
3. Confirmar a entrega e a devolução com QR Codes únicos e registar o estado do aparelho.
4. Guardar todos os dados numa base de dados relacional, acedida por uma API REST.
5. Cumprir o RGPD e as boas práticas de usabilidade definidas no Style Guide do projeto.
6. Avaliar a interface com utilizadores e permitir avaliar os aparelhos depois de cada aluguer.

## d. Processo

### i. Metodologia utilizada

Metodologia ágil com iterações semanais, acompanhadas nas aulas de Projeto e registadas no GitHub Projects. O código evoluiu por entregas incrementais: proposta e mockups (1.ª entrega), versão alfa com servidor, BD e app ligada à API (2.ª entrega) e versão final (3.ª entrega). A parte de UX seguiu um processo centrado no utilizador em duas fases. Na Fase 1: questionário online (6 participantes), análise da concorrência, personas e mapas de jornada, avaliação heurística dos mockups (19 problemas) e Mobile Style Guide. Na Fase 2: arquitetura de informação, user task flow, 16 ecrãs anotados no Figma e teste de usabilidade com 8 participantes (walkthrough, Think Aloud, screen recording e questionário pós-tarefa), com refinamentos priorizados.

### ii. Ferramentas utilizadas

Git e GitHub (controlo de versões e documentação), GitHub Projects (gestão de tarefas), Figma (mockups, protótipo e Style Guide), Google Forms (questionários), Visual Studio Code e Android Studio (desenvolvimento), MySQL Workbench (base de dados).

### iii. Tecnologias utilizadas

Flutter e Dart (app Android/iOS, MVC); `flutter_map` com OpenStreetMap, `geolocator`, `qr_flutter`, `mobile_scanner`, `image_picker`, `sqflite` e `shared_preferences`; Node.js com Express (API REST); MySQL (base de dados relacional); JWT (sessões) e bcrypt (palavras-passe).

### iv. Estrutura da equipa

| Elemento | Responsabilidades principais |
|---|---|
| Augusto Mendes (20252082) | App móvel (Flutter): estrutura, login, reservas e QR Code; base de dados (com o Guilherme); apoio no mapa e na pesquisa |
| Bernardo Bravo (20251740) | Gestão e documentação (GitHub Projects, relatórios, apresentações); API (Node.js) e documentação REST; apoio na app |
| Denzel Antunes (20251702) | Design e usabilidade (Figma, personas, testes); app móvel: mapa, pesquisa e publicar aparelho; apoio na gestão |
| Guilherme Rodrigues (20251680) | Base de dados (modelo ER, SQL, relatório de BD); apoio no design e no backend |

A percentagem de contribuição de cada elemento por tarefa está no relatório final (Tabela 1).

## e. Resultados

### i. Descrição da solução desenvolvida

App Flutter com uma entrada (boas-vindas, login, registo e recuperação da palavra-passe) e quatro separadores (Explorar, Os meus aparelhos, Reservas e Perfil), num total de 21 ecrãs. A app comunica com uma API REST em Node.js com 24 endpoints, que lê e grava numa base de dados MySQL com 11 tabelas e dados de exemplo fictícios (7 utilizadores, 11 dispositivos e 23 reservas).

### ii. Funcionalidades principais

* Registo com consentimento RGPD, login, recuperação da palavra-passe, edição do perfil e apagamento da conta.
* Pesquisa por texto, categoria e distância, com vista em lista, grelha ou mapa (OpenStreetMap) e localização por GPS.
* Detalhe do aparelho com fotografias, opiniões, calendário de disponibilidade e preço total.
* Pedido de reserva, aceitação ou recusa pelo dono e cancelamento por quem pediu.
* Publicação, edição e remoção de anúncios com até 5 fotografias, preço sugerido e rascunhos guardados no telemóvel.
* Entrega e devolução com QR Code (gerado e lido com a câmara) e registo da condição do aparelho.
* Avaliação do aparelho (1 a 5 estrelas e comentário) e favoritos.

### iii. Contributos relevantes

* Mecanismo de confiança com dois códigos por reserva, validados pelo servidor, e código manual como alternativa à câmara.
* Histórico dos estados das reservas e da condição dos aparelhos, que permite saber quando cada mudança aconteceu e detetar danos.
* Desenho orientado à privacidade: zona aproximada em vez da posição, GPS só no telemóvel e apagamento dos dados no servidor e no telemóvel.
* Teste de usabilidade com 8 participantes e refinamentos priorizados por severidade.

## f. Reflexão

### i. Lições aprendidas

* A pesquisa mudou decisões de design: as categorias passaram a refletir o que os participantes alugariam e o fluxo do QR Code foi separado por papel.
* A avaliação heurística feita cedo, sobre mockups de baixa fidelidade, encontrou 8 problemas de severidade alta antes de haver código.
* Definir cedo o contrato da API (endpoints e formato JSON) facilitou trabalhar em paralelo na app e no servidor.
* O teste de usabilidade mostrou que as dúvidas aparecem nos momentos de compromisso (enviar o pedido, publicar, entregar) e não na navegação: as garantias de confiança existiam, mas nem sempre estavam visíveis.
* Guardar o histórico dos estados, em vez de só o estado atual, tornou a base de dados mais útil para responder a perguntas sobre o uso da app.

### ii. Limitações

* O método de Monte Carlo (Matemática Discreta) não foi implementado: o preço sugerido é a média da categoria.
* A morada exata de levantamento ainda não é enviada depois de o pedido ser aceite; a app mostra só a zona aproximada.
* O «perfil verificado» tem sempre o valor falso, e não há notificações reais nem pagamento com caução.
* A API corre em HTTP na rede local, sem HTTPS.
* Os refinamentos v2 do teste de usabilidade ainda não estão todos na app.

### iii. Trabalho futuro

* Passar para a app os refinamentos v2 do teste de usabilidade e fazer uma segunda ronda de testes.
* Enviar a morada exata depois da aceitação, implementar o perfil verificado e usar HTTPS.
* Caução ou seguro opcional e notificações sobre reservas e devoluções.
* Sugestão de preço com o método de Monte Carlo, comparada com a média da categoria.

## Imagens (pasta 02_Imagens)

| Ficheiro | Tipo | Descrição |
|---|---|---|
| `img_01.png` | Artefacto produzido | Arquitetura da versão alfa (2.ª entrega) |
| `img_02.png` | Artefacto produzido | Modelo Entidade-Relação final (11 tabelas) |
| `img_03.png` | Conceito | Diagrama de classes final |
| `img_04.png` | Interfaces | Mobile App Style Guide completo (Fase 1) |
| `img_05.png` | Protótipo / Interfaces | Ecrãs de alta fidelidade A1 (Explorar), A2 (Detalhe e calendário) e A4 (Levantamento) |
| `img_06.png` | Interfaces | Componentes: botões, campos, chips, cartão, calendário, estados, navegação e feedback |
| `img_07.png` | Interfaces | Tipografia, cores com contraste e grelha/layout |
| `img_08.png` | Processo de trabalho | Persona Lukati e mapa de empatia (Relatório UX da Fase 1) |
| `img_09.png` | Processo de trabalho | User Journey Map de Lukati (Relatório UX da Fase 1) |
| `img_10.png` | Mockups / Testes | Ecrãs de baixa fidelidade A1–A6 inspecionados na avaliação heurística |
| `img_11.png` | Mockups | Anexo A da Proposta v1: mockups dos casos de utilização UC1 a UC3 |
| `img_12.png` | Processo de trabalho | Gráfico de Gantt da 2.ª entrega |
| `img_13.png` | Mockups | Mockups novos da 2.ª entrega: iniciar sessão, «Os meus aparelhos» e pedidos recebidos |
| `img_14.png` | Processo de trabalho | Gráfico de Gantt final |
| `img_15.png` | Conceitos | Arquitetura de informação da app (Relatório UX da Fase 2) |
| `img_16.png` | Conceitos | User task flow das três tarefas principais (Relatório UX da Fase 2) |
| `img_17.png` | Interfaces / Produto final | Ecrãs de alta fidelidade anotados A1 a B3 (alugar e publicar) |
| `img_18.png` | Interfaces / Produto final | Ecrãs de alta fidelidade anotados B4 a C7 (pedidos, QR Code, registo do estado e avaliação) |
| `img_19.png` | Testes | Resultados do teste de usabilidade (n = 8): conclusão das tarefas, escalas e compreensão |
| `img_20.png` | Testes / Protótipos | Refinamentos v2 depois do teste (A3, B3, C2 e C4) |
| `img_21.png` | Artefacto produzido | Arquitetura final da solução (app, API e base de dados) |
| `img_22.png` | Produto final | Capturas da app: Explorar (mapa e lista), detalhe e calendário, pedido de reserva, «Os meus aparelhos» e adicionar aparelho |
| `img_23.png` | Produto final | Capturas da app: publicar, pedido recebido e aceite, QR Code, leitura do código, registo do estado e avaliação |
| `img_24.png` | Produto final | Capturas da app: boas-vindas, criar conta, iniciar sessão, recuperar a palavra-passe, perfil, editar perfil e favoritos |
| `img_25.png` | Artefacto produzido | Poster da aplicação (3.ª entrega) |
