-- =====================================================================
-- Share IT · create.sql (grupo g07)
-- Cria a base de dados share_it com as tabelas e as chaves estrangeiras.
-- Executar ANTES do populate.sql.
-- =====================================================================

drop database if exists share_it;
create database share_it character set utf8mb4 collate utf8mb4_unicode_ci;
use share_it;

create table utilizador (
					uti_id int not null auto_increment,
					uti_nome VARCHAR(60) not null, 				#nome do utilizador
					uti_email VARCHAR(60) not null, 			#email (login)
					uti_palavra_passe_hash VARCHAR(100) not null, 	#hash da palavra-passe (nunca guardar em texto simples)
					uti_localizacao_aproximada VARCHAR(60), 	#localizacao aproximada do utilizador
					primary key (uti_id),
					unique (uti_email)
);

create table categoria (
					cat_id int not null auto_increment,
					cat_nome VARCHAR(40) not null, 				#nome da categoria
					primary key (cat_id)
);

create table dispositivo (
					dis_id int not null auto_increment,
					dis_marca VARCHAR(40) not null,
					dis_modelo VARCHAR(60) not null,
					dis_descricao VARCHAR(255),
					dis_preco_dia decimal(6,2) not null, 		#preco de aluguer por dia
					dis_localizacao_aproximada VARCHAR(60),
					dis_morada_levantamento VARCHAR(100),
					dis_uti_id int not null, 					#FK para o dono do dispositivo
					dis_cat_id int not null, 					#FK para a categoria
					primary key (dis_id)
);

create table condicao (
					con_id int not null auto_increment,
					con_nome VARCHAR(20) not null, 				#novo, muito bom, bom, usado
					primary key (con_id)
);

create table dispcondicao (
					dco_id int not null auto_increment,
					dco_data date not null, 					#data em que o dispositivo passou a esta condicao
					dco_dis_id int not null, 					#FK para o dispositivo
					dco_con_id int not null, 					#FK para a condicao
					primary key (dco_id)
);

create table fotografia (
					fot_id int not null auto_increment,
					fot_url VARCHAR(200) not null, 				#caminho da imagem guardada no servidor
					fot_ordem int not null, 					#ordem de apresentacao
					fot_dis_id int not null, 					#FK para o dispositivo
					primary key (fot_id)
);

create table disponibilidade (
					dsp_id int not null auto_increment,
					dsp_data_inicio date not null,
					dsp_data_fim date not null,
					dsp_dis_id int not null, 					#FK para o dispositivo
					primary key (dsp_id)
);

create table reserva (
					res_id int not null auto_increment,
					res_preco_total decimal(8,2) not null,
					res_data_inicio date not null,
					res_data_fim date not null,
					res_token_levantamento VARCHAR(64) not null, 	#token aleatorio gerado pelo servidor (QR Code do levantamento)
					res_token_devolucao VARCHAR(64) not null, 		#token aleatorio gerado pelo servidor (QR Code da devolucao)
					res_estado_ao_levantar VARCHAR(255), 		#estado do dispositivo registado no levantamento
					res_estado_ao_devolver VARCHAR(255), 		#estado do dispositivo registado na devolucao
					res_uti_id int not null, 					#FK para o arrendatario
					res_dis_id int not null, 					#FK para o dispositivo
					primary key (res_id),
					unique (res_token_levantamento),
					unique (res_token_devolucao)
);

create table estado (
					est_id int not null auto_increment,
					est_nome VARCHAR(20) not null, 				#pendente, confirmada, em_curso, concluida, cancelada
					primary key (est_id)
);

create table reservaestado (
					ree_id int not null auto_increment,
					ree_datahora datetime not null, 			#quando a reserva passou a este estado
					ree_res_id int not null, 					#FK para a reserva
					ree_est_id int not null, 					#FK para o estado
					primary key (ree_id)
);

create table rating (
					rat_id int not null auto_increment,
					rat_valor int not null, 					#nota de 1 a 5
					rat_comentario VARCHAR(255), 				#comentario sobre o dispositivo (opcional)
					rat_data date not null, 					#data da avaliacao
					rat_uti_id int not null, 					#FK para o utilizador que avalia
					rat_dis_id int not null, 					#FK para o dispositivo avaliado
					primary key (rat_id)
);


-- Foreign Keys

alter table dispositivo
add constraint dispositivo_fk_utilizador
foreign key (dis_uti_id) references utilizador(uti_id)
ON DELETE NO ACTION ON UPDATE NO ACTION;

alter table dispositivo
add constraint dispositivo_fk_categoria
foreign key (dis_cat_id) references categoria(cat_id)
ON DELETE NO ACTION ON UPDATE NO ACTION;

alter table dispcondicao
add constraint dispcondicao_fk_dispositivo
foreign key (dco_dis_id) references dispositivo(dis_id)
ON DELETE NO ACTION ON UPDATE NO ACTION;

alter table dispcondicao
add constraint dispcondicao_fk_condicao
foreign key (dco_con_id) references condicao(con_id)
ON DELETE NO ACTION ON UPDATE NO ACTION;

alter table fotografia
add constraint fotografia_fk_dispositivo
foreign key (fot_dis_id) references dispositivo(dis_id)
ON DELETE NO ACTION ON UPDATE NO ACTION;

alter table disponibilidade
add constraint disponibilidade_fk_dispositivo
foreign key (dsp_dis_id) references dispositivo(dis_id)
ON DELETE NO ACTION ON UPDATE NO ACTION;

alter table reserva
add constraint reserva_fk_utilizador
foreign key (res_uti_id) references utilizador(uti_id)
ON DELETE NO ACTION ON UPDATE NO ACTION;

alter table reserva
add constraint reserva_fk_dispositivo
foreign key (res_dis_id) references dispositivo(dis_id)
ON DELETE NO ACTION ON UPDATE NO ACTION;

alter table reservaestado
add constraint reservaestado_fk_reserva
foreign key (ree_res_id) references reserva(res_id)
ON DELETE NO ACTION ON UPDATE NO ACTION;

alter table reservaestado
add constraint reservaestado_fk_estado
foreign key (ree_est_id) references estado(est_id)
ON DELETE NO ACTION ON UPDATE NO ACTION;

alter table rating
add constraint rating_fk_utilizador
foreign key (rat_uti_id) references utilizador(uti_id)
ON DELETE NO ACTION ON UPDATE NO ACTION;

alter table rating
add constraint rating_fk_dispositivo
foreign key (rat_dis_id) references dispositivo(dis_id)
ON DELETE NO ACTION ON UPDATE NO ACTION;
