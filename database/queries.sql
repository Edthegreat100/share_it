-- Share IT - queries


-- 1 - Quais os dispositivos publicados, com a categoria e o nome do dono?
Select dis_marca, dis_modelo, cat_nome, uti_nome
From dispositivo, categoria, utilizador
Where dis_cat_id = cat_id And dis_uti_id = uti_id;


-- 2 - Quais os dispositivos da categoria 'Gaming', do mais barato para o mais caro?
Select dis_marca, dis_modelo, dis_preco_dia
From dispositivo, categoria
Where dis_cat_id = cat_id And cat_nome = 'Gaming'
Order by dis_preco_dia;


-- 3 - Quais os dispositivos com preço por dia até 15 euros?
Select dis_marca, dis_modelo, dis_preco_dia
From dispositivo
Where dis_preco_dia <= 15;


-- 4 - Quantos dispositivos há em cada categoria?
Select cat_nome, count(*) as num
From dispositivo, categoria
Where dis_cat_id = cat_id
Group by cat_nome;


-- 5 - Quais as fotografias do dispositivo 'EOS R50', pela ordem de apresentação?
Select fot_url, fot_ordem
From fotografia, dispositivo
Where fot_dis_id = dis_id And dis_modelo = 'EOS R50'
Order by fot_ordem;


-- 6 - Quais as reservas do utilizador 'Charlie Alexandre'?
Select dis_marca, dis_modelo, res_data_inicio, res_data_fim, res_preco_total
From reserva, dispositivo, utilizador
Where res_dis_id = dis_id And res_uti_id = uti_id And uti_nome = 'Charlie Alexandre'
Order by res_data_inicio;


-- 7 - Qual o estado atual de cada reserva?
-- (o estado atual é o mais recente da tabela reservaestado)
Select res_id, uti_nome, dis_modelo, est_nome
From reserva, utilizador, dispositivo, reservaestado, estado
Where res_uti_id = uti_id And res_dis_id = dis_id
  And ree_res_id = res_id And ree_est_id = est_id
  And (ree_res_id, ree_datahora) in (Select ree_res_id, max(ree_datahora)
                                     From reservaestado
                                     Group by ree_res_id)
Order by res_id;


-- 8 - Qual a condição atual de cada dispositivo?
Select dis_marca, dis_modelo, con_nome
From dispositivo, dispcondicao, condicao
Where dco_dis_id = dis_id And dco_con_id = con_id
  And (dco_dis_id, dco_data) in (Select dco_dis_id, max(dco_data)
                                 From dispcondicao
                                 Group by dco_dis_id);


-- 9 - Quais as reservas que foram canceladas?
Select res_id, uti_nome, dis_modelo, res_data_inicio, res_data_fim
From reserva, utilizador, dispositivo, reservaestado, estado
Where res_uti_id = uti_id And res_dis_id = dis_id
  And ree_res_id = res_id And ree_est_id = est_id And est_nome = 'cancelada';


-- 10 - Quais as reservas de uma semana ou mais (7 dias ou mais)?
Select uti_nome, dis_modelo, res_data_inicio, res_data_fim,
       datediff(res_data_fim, res_data_inicio) + 1 as dias
From reserva, utilizador, dispositivo
Where res_uti_id = uti_id And res_dis_id = dis_id
  And datediff(res_data_fim, res_data_inicio) + 1 >= 7;


-- 11 - Quantas reservas tem cada dispositivo?
Select dis_marca, dis_modelo, count(*) as num
From reserva, dispositivo
Where res_dis_id = dis_id
Group by dis_id, dis_marca, dis_modelo
Order by num desc;


-- 12 - Qual a nota média de cada dispositivo?
Select dis_marca, dis_modelo, round(avg(rat_valor), 2) as media, count(*) as num_ratings
From rating, dispositivo
Where rat_dis_id = dis_id
Group by dis_id, dis_marca, dis_modelo
Order by media desc;


-- 13 - Quais os dispositivos com a melhor nota média?
Select dis_marca, dis_modelo, avg(rat_valor) as media
From rating, dispositivo
Where rat_dis_id = dis_id
Group by dis_id, dis_marca, dis_modelo
Having avg(rat_valor) = (Select max(media)
                         From (Select avg(rat_valor) as media
                               From rating
                               Group by rat_dis_id) t);


-- 14 - Qual o utilizador que fez mais reservas?
Select uti_nome, count(*) as num
From reserva, utilizador
Where res_uti_id = uti_id
Group by uti_id, uti_nome
Having count(*) = (Select max(num)
                   From (Select count(*) as num
                         From reserva
                         Group by res_uti_id) t);


-- 15 - Quanto ganhou cada dono com as reservas concluídas?
Select uti_nome, sum(res_preco_total) as total
From reserva, dispositivo, utilizador, reservaestado, estado
Where res_dis_id = dis_id And dis_uti_id = uti_id
  And ree_res_id = res_id And ree_est_id = est_id And est_nome = 'concluida'
Group by uti_id, uti_nome
Order by total desc;


-- 16 - Quais os utilizadores que são donos e também alugam dispositivos?
Select uti_nome
From utilizador
Where uti_id in (Select dis_uti_id From dispositivo)
  And uti_id in (Select res_uti_id From reserva);


-- 17 - Quais os utilizadores que só alugam (não têm dispositivos publicados)?
Select uti_nome
From utilizador
Where uti_id not in (Select dis_uti_id From dispositivo);


-- 18 - Quais os dispositivos que ainda não têm nenhum rating?
Select dis_marca, dis_modelo
From dispositivo
Where dis_id not in (Select rat_dis_id From rating);


-- 19 - Quais os dispositivos disponíveis no dia 2026-12-20 e sem reserva nesse dia?
Select dis_marca, dis_modelo, dis_preco_dia
From dispositivo, disponibilidade
Where dsp_dis_id = dis_id
  And '2026-12-20' between dsp_data_inicio and dsp_data_fim
  And dis_id not in (Select res_dis_id
                     From reserva
                     Where '2026-12-20' between res_data_inicio and res_data_fim);


-- 20 - Quais os ratings e comentários do dispositivo 'Mini 4 Pro'?
Select uti_nome, rat_valor, rat_comentario, rat_data
From rating, utilizador, dispositivo
Where rat_uti_id = uti_id And rat_dis_id = dis_id And dis_modelo = 'Mini 4 Pro'
Order by rat_data;
