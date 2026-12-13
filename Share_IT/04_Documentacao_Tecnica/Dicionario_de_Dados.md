# Dicionário de Dados (versão final)

Descrição das tabelas da base de dados `share_it` (MySQL), criadas pelo `database/create.sql`.
Todas as colunas têm o prefixo da tabela (ex.: `uti_` em `utilizador`).

![Modelo Entidade-Relação](imagens/modelo_er.png)

## Relações

* Um **utilizador** publica vários **dispositivos**, faz várias **reservas** e escreve várias avaliações (**rating**).
* Uma **categoria** agrupa vários **dispositivos**.
* Um **dispositivo** tem várias **fotografias**, **disponibilidades**, **reservas** e avaliações.
* A **condição** de um dispositivo é guardada como histórico em **dispcondicao**: cada mudança é uma linha nova e a condição atual é a mais recente.
* O **estado** de uma reserva é guardado como histórico em **reservaestado**: cada mudança (pedido, aceite, entregue…) é uma linha nova com data e hora, e o estado atual é a mais recente.
* A reserva guarda só quem aluga. O dono descobre-se pelo dispositivo, para não repetir dados.

## utilizador

| Coluna | Tipo | Obrigatória | Descrição |
|---|---|---|---|
| `uti_id` | INT, PK, auto_increment | Sim | Número do utilizador |
| `uti_nome` | VARCHAR(60) | Sim | Nome |
| `uti_email` | VARCHAR(60), único | Sim | Email usado no login |
| `uti_palavra_passe_hash` | VARCHAR(100) | Sim | Palavra-passe cifrada com bcrypt (nunca em texto simples) |
| `uti_localizacao_aproximada` | VARCHAR(60) | Não | Zona onde vive (ex.: Lisboa). Serve para calcular distâncias |

## categoria

| Coluna | Tipo | Obrigatória | Descrição |
|---|---|---|---|
| `cat_id` | INT, PK | Sim | Número da categoria |
| `cat_nome` | VARCHAR(40) | Sim | Nome (ex.: Fotografia) |

## dispositivo

| Coluna | Tipo | Obrigatória | Descrição |
|---|---|---|---|
| `dis_id` | INT, PK | Sim | Número do dispositivo |
| `dis_marca` | VARCHAR(40) | Sim | Marca (ex.: Canon). A API grava «—» se ficar vazia |
| `dis_modelo` | VARCHAR(60) | Sim | Modelo (ex.: EOS R50) |
| `dis_descricao` | VARCHAR(255) | Não | Acessórios e notas |
| `dis_preco_dia` | DECIMAL(6,2) | Sim | Preço por dia, em euros |
| `dis_localizacao_aproximada` | VARCHAR(60) | Não | Zona mostrada aos outros utilizadores |
| `dis_morada_levantamento` | VARCHAR(100) | Não | Morada exata, só para depois de a reserva ser aceite |
| `dis_uti_id` | INT, FK → utilizador | Sim | Dono |
| `dis_cat_id` | INT, FK → categoria | Sim | Categoria |

## condicao

Valores fixos: `novo`, `muito bom`, `bom`, `usado` (nesta ordem, do melhor para o pior).

| Coluna | Tipo | Obrigatória | Descrição |
|---|---|---|---|
| `con_id` | INT, PK | Sim | Número da condição |
| `con_nome` | VARCHAR(20) | Sim | Nome da condição |

## dispcondicao

Histórico da condição de cada dispositivo.

| Coluna | Tipo | Obrigatória | Descrição |
|---|---|---|---|
| `dco_id` | INT, PK | Sim | Número do registo |
| `dco_data` | DATE | Sim | Dia em que o dispositivo passou a esta condição |
| `dco_dis_id` | INT, FK → dispositivo | Sim | Dispositivo |
| `dco_con_id` | INT, FK → condicao | Sim | Condição |

A API acrescenta uma linha ao publicar e sempre que o dono muda a condição em «Editar anúncio».

## fotografia

| Coluna | Tipo | Obrigatória | Descrição |
|---|---|---|---|
| `fot_id` | INT, PK | Sim | Número da fotografia |
| `fot_url` | VARCHAR(200) | Sim | Caminho no servidor (ex.: `/uploads/dispositivos/7_ab12.jpg`) |
| `fot_ordem` | INT | Sim | Ordem (1 = principal) |
| `fot_dis_id` | INT, FK → dispositivo | Sim | Dispositivo |

Cada anúncio tem no máximo 5 fotografias (regra da API).

## disponibilidade

| Coluna | Tipo | Obrigatória | Descrição |
|---|---|---|---|
| `dsp_id` | INT, PK | Sim | Número da janela |
| `dsp_data_inicio` | DATE | Sim | Primeiro dia em que se pode alugar |
| `dsp_data_fim` | DATE | Sim | Último dia em que se pode alugar |
| `dsp_dis_id` | INT, FK → dispositivo | Sim | Dispositivo |

Ao publicar, a API cria uma janela de 365 dias a partir de hoje.

## reserva

| Coluna | Tipo | Obrigatória | Descrição |
|---|---|---|---|
| `res_id` | INT, PK | Sim | Número da reserva |
| `res_preco_total` | DECIMAL(8,2) | Sim | Preço por dia × número de dias (início e fim incluídos) |
| `res_data_inicio` | DATE | Sim | Dia do levantamento |
| `res_data_fim` | DATE | Sim | Dia da devolução |
| `res_token_levantamento` | VARCHAR(64), único | Sim | Código aleatório do QR Code do levantamento |
| `res_token_devolucao` | VARCHAR(64), único | Sim | Código aleatório do QR Code da devolução |
| `res_estado_ao_levantar` | VARCHAR(255) | Não | Estado do aparelho registado na entrega |
| `res_estado_ao_devolver` | VARCHAR(255) | Não | Estado do aparelho registado na devolução |
| `res_uti_id` | INT, FK → utilizador | Sim | Quem aluga |
| `res_dis_id` | INT, FK → dispositivo | Sim | Dispositivo |

## estado

Valores fixos: `pendente`, `confirmada`, `em_curso`, `concluida`, `cancelada`, `recusada`.
A API acrescenta os que faltarem quando arranca.

| Coluna | Tipo | Obrigatória | Descrição |
|---|---|---|---|
| `est_id` | INT, PK | Sim | Número do estado |
| `est_nome` | VARCHAR(20) | Sim | Nome do estado |

## reservaestado

Histórico do estado de cada reserva.

| Coluna | Tipo | Obrigatória | Descrição |
|---|---|---|---|
| `ree_id` | INT, PK | Sim | Número do registo |
| `ree_datahora` | DATETIME | Sim | Quando a reserva passou a este estado |
| `ree_res_id` | INT, FK → reserva | Sim | Reserva |
| `ree_est_id` | INT, FK → estado | Sim | Estado |

Ciclo normal: `pendente` → `confirmada` → `em_curso` → `concluida`. Um pedido pendente pode passar a `cancelada` (quem pediu) ou `recusada` (o dono).

## rating

Avaliação de um dispositivo por quem o alugou.

| Coluna | Tipo | Obrigatória | Descrição |
|---|---|---|---|
| `rat_id` | INT, PK | Sim | Número da avaliação |
| `rat_valor` | INT | Sim | Nota de 1 a 5 |
| `rat_comentario` | VARCHAR(255) | Não | Comentário |
| `rat_data` | DATE | Sim | Dia da avaliação |
| `rat_uti_id` | INT, FK → utilizador | Sim | Quem avaliou |
| `rat_dis_id` | INT, FK → dispositivo | Sim | Dispositivo avaliado |

Regras da API: só quem alugou avalia, só depois de uma reserva concluída e só uma vez por dispositivo. A média de um dono é a média das avaliações dos seus dispositivos.
