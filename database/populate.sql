-- Share IT - populates (dados das personas do guia de dados)
-- palavra-passe de todas as contas: 123456 (guardada como hash bcrypt)

insert into utilizador (uti_nome, uti_email, uti_palavra_passe_hash, uti_localizacao_aproximada) values ('Jacinto João', 'jacinto.joao@gmail.com', '$2y$12$kosi96P8eYhxogKyWOTUBek36jqa7KdhHqubqvTHpYCm6cagycTQG', 'Lisboa');		# 1 - Persona 1
insert into utilizador (uti_nome, uti_email, uti_palavra_passe_hash, uti_localizacao_aproximada) values ('Paula Antunes', 'paula.antunes@sapo.pt', '$2y$12$DGdF32xeb5PEEDhg472vSuuXVVAzvEzWw6tSAm.wdYUg1hfANq.iO', 'Loures');		# 2 - Persona 2
insert into utilizador (uti_nome, uti_email, uti_palavra_passe_hash, uti_localizacao_aproximada) values ('Bruno Baya', 'bruno.baya@gmail.com', '$2y$12$wBbunJ0SiHpBIAJLKJx5v.QroytdN43OMgseXzO00gkKMKnlsQbtu', 'Odivelas');		# 3 - Persona 3
insert into utilizador (uti_nome, uti_email, uti_palavra_passe_hash, uti_localizacao_aproximada) values ('Ana Lukati', 'ana.lukati@outlook.pt', '$2y$12$eRso9TdfgZmo3pLS4sg1BuHJ/ARKOR5BNs2wUFBcU9QONKL8NhE6q', 'Almada');		# 4 - Persona 4
insert into utilizador (uti_nome, uti_email, uti_palavra_passe_hash, uti_localizacao_aproximada) values ('Charlie Alexandre', 'charlie.alexandre@gmail.com', '$2y$12$LYdMAw0Gxe4W6HX5k1I.z.XN5nmHJURnu9lNjPPlEl8ifR0tlHrkO', 'Lisboa');		# 5 - Persona 5
insert into utilizador (uti_nome, uti_email, uti_palavra_passe_hash, uti_localizacao_aproximada) values ('Carolina Mendes', 'carolina.mendes@gmail.com', '$2y$12$7Z.yqUeG1RKN161xt/akDedOMVdzrPKhMT/GGO1FuNmtD/cux2p9u', 'Sintra');		# 6 - Persona 6
insert into utilizador (uti_nome, uti_email, uti_palavra_passe_hash, uti_localizacao_aproximada) values ('Álvaro Bravo', 'alvaro.bravo@sapo.pt', '$2y$12$WGugxIFKUpbH7eWD6LMnMu1dmJgIwNvXnRxfm7pnSrh5DuoOtgUy6', 'Amadora');		# 7 - Persona 7

insert into categoria (cat_nome) values ('Fotografia');		# 1 - Fotografia
insert into categoria (cat_nome) values ('Áudio');		# 2 - Áudio
insert into categoria (cat_nome) values ('Gaming');		# 3 - Gaming
insert into categoria (cat_nome) values ('Informática');		# 4 - Informática
insert into categoria (cat_nome) values ('Drones');		# 5 - Drones

insert into condicao (con_nome) values ('novo');		# 1 - novo
insert into condicao (con_nome) values ('muito bom');		# 2 - muito bom
insert into condicao (con_nome) values ('bom');		# 3 - bom
insert into condicao (con_nome) values ('usado');		# 4 - usado

insert into estado (est_nome) values ('pendente');		# 1 - pendente
insert into estado (est_nome) values ('confirmada');		# 2 - confirmada
insert into estado (est_nome) values ('em_curso');		# 3 - em_curso
insert into estado (est_nome) values ('concluida');		# 4 - concluida
insert into estado (est_nome) values ('cancelada');		# 5 - cancelada

insert into dispositivo (dis_marca, dis_modelo, dis_descricao, dis_preco_dia, dis_localizacao_aproximada, dis_morada_levantamento, dis_uti_id, dis_cat_id) values ('Canon', 'EOS R50', 'Câmara mirrorless com objetiva 18-45mm e cartão de 64GB', 15.00, 'Lisboa', 'Rua da Prata, 112, Lisboa', 1, 1);		# 1 - Canon EOS R50 (Persona 1)
insert into dispositivo (dis_marca, dis_modelo, dis_descricao, dis_preco_dia, dis_localizacao_aproximada, dis_morada_levantamento, dis_uti_id, dis_cat_id) values ('Sony', 'Alpha 7 III', 'Câmara full-frame, inclui 2 baterias e carregador', 25.00, 'Lisboa', 'Rua da Prata, 112, Lisboa', 1, 1);		# 2 - Sony Alpha 7 III (Persona 1)
insert into dispositivo (dis_marca, dis_modelo, dis_descricao, dis_preco_dia, dis_localizacao_aproximada, dis_morada_levantamento, dis_uti_id, dis_cat_id) values ('DJI', 'Mini 4 Pro', 'Drone com câmara 4K, 3 baterias e comando com ecrã', 30.00, 'Lisboa', 'Rua da Prata, 112, Lisboa', 1, 5);		# 3 - DJI Mini 4 Pro (Persona 1)
insert into dispositivo (dis_marca, dis_modelo, dis_descricao, dis_preco_dia, dis_localizacao_aproximada, dis_morada_levantamento, dis_uti_id, dis_cat_id) values ('JBL', 'PartyBox 310', 'Coluna portátil com luzes, bateria até 18 horas', 12.50, 'Loures', 'Rua da República, 24, Loures', 2, 2);		# 4 - JBL PartyBox 310 (Persona 2)
insert into dispositivo (dis_marca, dis_modelo, dis_descricao, dis_preco_dia, dis_localizacao_aproximada, dis_morada_levantamento, dis_uti_id, dis_cat_id) values ('Bose', 'QuietComfort 45', 'Auscultadores com cancelamento de ruído', 5.00, 'Loures', 'Rua da República, 24, Loures', 2, 2);		# 5 - Bose QuietComfort 45 (Persona 2)
insert into dispositivo (dis_marca, dis_modelo, dis_descricao, dis_preco_dia, dis_localizacao_aproximada, dis_morada_levantamento, dis_uti_id, dis_cat_id) values ('Sony', 'PlayStation 5', 'Consola com 2 comandos e 3 jogos', 10.00, 'Odivelas', 'Avenida D. Dinis, 8, Odivelas', 3, 3);		# 6 - Sony PlayStation 5 (Persona 3)
insert into dispositivo (dis_marca, dis_modelo, dis_descricao, dis_preco_dia, dis_localizacao_aproximada, dis_morada_levantamento, dis_uti_id, dis_cat_id) values ('Nintendo', 'Switch OLED', 'Consola portátil com estojo e 2 jogos', 8.00, 'Odivelas', 'Avenida D. Dinis, 8, Odivelas', 3, 3);		# 7 - Nintendo Switch OLED (Persona 3)
insert into dispositivo (dis_marca, dis_modelo, dis_descricao, dis_preco_dia, dis_localizacao_aproximada, dis_morada_levantamento, dis_uti_id, dis_cat_id) values ('Meta', 'Quest 3', 'Óculos de realidade virtual com 2 comandos', 12.00, 'Odivelas', 'Avenida D. Dinis, 8, Odivelas', 3, 3);		# 8 - Meta Quest 3 (Persona 3)
insert into dispositivo (dis_marca, dis_modelo, dis_descricao, dis_preco_dia, dis_localizacao_aproximada, dis_morada_levantamento, dis_uti_id, dis_cat_id) values ('Apple', 'MacBook Air M2', 'Portátil de 13 polegadas, 8GB RAM, 256GB', 20.00, 'Almada', 'Rua Capitão Leitão, 51, Almada', 4, 4);		# 9 - Apple MacBook Air M2 (Persona 4)
insert into dispositivo (dis_marca, dis_modelo, dis_descricao, dis_preco_dia, dis_localizacao_aproximada, dis_morada_levantamento, dis_uti_id, dis_cat_id) values ('Apple', 'iPad Pro 11"', 'Tablet com Apple Pencil e capa com teclado', 15.00, 'Almada', 'Rua Capitão Leitão, 51, Almada', 4, 4);		# 10 - Apple iPad Pro 11" (Persona 4)
insert into dispositivo (dis_marca, dis_modelo, dis_descricao, dis_preco_dia, dis_localizacao_aproximada, dis_morada_levantamento, dis_uti_id, dis_cat_id) values ('Epson', 'EF-12', 'Projetor Full HD com colunas integradas', 18.00, 'Almada', 'Rua Capitão Leitão, 51, Almada', 4, 4);		# 11 - Epson EF-12 (Persona 4)

insert into dispcondicao (dco_data, dco_dis_id, dco_con_id) values ('2026-09-01', 1, 2);		# dispositivo 1: muito bom
insert into dispcondicao (dco_data, dco_dis_id, dco_con_id) values ('2026-09-01', 2, 3);		# dispositivo 2: bom
insert into dispcondicao (dco_data, dco_dis_id, dco_con_id) values ('2026-09-01', 3, 1);		# dispositivo 3: novo
insert into dispcondicao (dco_data, dco_dis_id, dco_con_id) values ('2026-09-01', 4, 2);		# dispositivo 4: muito bom
insert into dispcondicao (dco_data, dco_dis_id, dco_con_id) values ('2026-09-01', 5, 3);		# dispositivo 5: bom
insert into dispcondicao (dco_data, dco_dis_id, dco_con_id) values ('2026-09-01', 6, 3);		# dispositivo 6: bom
insert into dispcondicao (dco_data, dco_dis_id, dco_con_id) values ('2026-09-01', 7, 2);		# dispositivo 7: muito bom
insert into dispcondicao (dco_data, dco_dis_id, dco_con_id) values ('2026-09-01', 8, 1);		# dispositivo 8: novo
insert into dispcondicao (dco_data, dco_dis_id, dco_con_id) values ('2026-09-01', 9, 2);		# dispositivo 9: muito bom
insert into dispcondicao (dco_data, dco_dis_id, dco_con_id) values ('2026-09-01', 10, 3);		# dispositivo 10: bom
insert into dispcondicao (dco_data, dco_dis_id, dco_con_id) values ('2026-09-01', 11, 2);		# dispositivo 11: muito bom

insert into fotografia (fot_url, fot_ordem, fot_dis_id) values ('uploads/dispositivos/1_1.jpg', 1, 1);
insert into fotografia (fot_url, fot_ordem, fot_dis_id) values ('uploads/dispositivos/1_2.jpg', 2, 1);
insert into fotografia (fot_url, fot_ordem, fot_dis_id) values ('uploads/dispositivos/2_1.jpg', 1, 2);
insert into fotografia (fot_url, fot_ordem, fot_dis_id) values ('uploads/dispositivos/3_1.jpg', 1, 3);
insert into fotografia (fot_url, fot_ordem, fot_dis_id) values ('uploads/dispositivos/3_2.jpg', 2, 3);
insert into fotografia (fot_url, fot_ordem, fot_dis_id) values ('uploads/dispositivos/4_1.jpg', 1, 4);
insert into fotografia (fot_url, fot_ordem, fot_dis_id) values ('uploads/dispositivos/5_1.jpg', 1, 5);
insert into fotografia (fot_url, fot_ordem, fot_dis_id) values ('uploads/dispositivos/5_2.jpg', 2, 5);
insert into fotografia (fot_url, fot_ordem, fot_dis_id) values ('uploads/dispositivos/6_1.jpg', 1, 6);
insert into fotografia (fot_url, fot_ordem, fot_dis_id) values ('uploads/dispositivos/7_1.jpg', 1, 7);
insert into fotografia (fot_url, fot_ordem, fot_dis_id) values ('uploads/dispositivos/7_2.jpg', 2, 7);
insert into fotografia (fot_url, fot_ordem, fot_dis_id) values ('uploads/dispositivos/8_1.jpg', 1, 8);
insert into fotografia (fot_url, fot_ordem, fot_dis_id) values ('uploads/dispositivos/9_1.jpg', 1, 9);
insert into fotografia (fot_url, fot_ordem, fot_dis_id) values ('uploads/dispositivos/9_2.jpg', 2, 9);
insert into fotografia (fot_url, fot_ordem, fot_dis_id) values ('uploads/dispositivos/10_1.jpg', 1, 10);
insert into fotografia (fot_url, fot_ordem, fot_dis_id) values ('uploads/dispositivos/11_1.jpg', 1, 11);
insert into fotografia (fot_url, fot_ordem, fot_dis_id) values ('uploads/dispositivos/11_2.jpg', 2, 11);

insert into disponibilidade (dsp_data_inicio, dsp_data_fim, dsp_dis_id) values ('2026-09-01', '2026-12-31', 1);
insert into disponibilidade (dsp_data_inicio, dsp_data_fim, dsp_dis_id) values ('2026-09-01', '2026-12-31', 2);
insert into disponibilidade (dsp_data_inicio, dsp_data_fim, dsp_dis_id) values ('2026-09-01', '2026-12-31', 3);
insert into disponibilidade (dsp_data_inicio, dsp_data_fim, dsp_dis_id) values ('2026-09-01', '2026-12-31', 4);
insert into disponibilidade (dsp_data_inicio, dsp_data_fim, dsp_dis_id) values ('2026-09-01', '2026-12-31', 5);
insert into disponibilidade (dsp_data_inicio, dsp_data_fim, dsp_dis_id) values ('2026-09-01', '2026-12-31', 6);
insert into disponibilidade (dsp_data_inicio, dsp_data_fim, dsp_dis_id) values ('2026-09-01', '2026-12-31', 7);
insert into disponibilidade (dsp_data_inicio, dsp_data_fim, dsp_dis_id) values ('2026-09-01', '2026-12-31', 8);
insert into disponibilidade (dsp_data_inicio, dsp_data_fim, dsp_dis_id) values ('2026-09-01', '2026-12-31', 9);
insert into disponibilidade (dsp_data_inicio, dsp_data_fim, dsp_dis_id) values ('2026-09-01', '2026-12-31', 10);
insert into disponibilidade (dsp_data_inicio, dsp_data_fim, dsp_dis_id) values ('2026-09-01', '2026-12-31', 11);

insert into reserva (res_preco_total, res_data_inicio, res_data_fim, res_token_levantamento, res_token_devolucao, res_estado_ao_levantar, res_estado_ao_devolver, res_uti_id, res_dis_id) values (175.00, '2026-09-07', '2026-09-13', '04e95a7bdf666700ee8560e06295d6d56017fc9364200590b80475fb5cad8aa3', '8ae511e3b72a36e1f67666ae561174ee9da8843e2f7bf8890bc3c58fff955213', 'Bom estado, pequenos sinais de uso', 'Bom estado, pequenos sinais de uso', 7, 2);		# 1 - Persona 7: Sony Alpha 7 III, 7 dias x 25.00
insert into reserva (res_preco_total, res_data_inicio, res_data_fim, res_token_levantamento, res_token_devolucao, res_estado_ao_levantar, res_estado_ao_devolver, res_uti_id, res_dis_id) values (45.00, '2026-09-19', '2026-09-21', 'a5612beaa1d47c4fc848dbc6f94df5d4c0736d502d792dd9dbf13d6a5b7a766f', '6e351bd80bd686462e94698ce49adea7224cf587b6812d339658a484dd907b84', 'Sem riscos, bateria a 100%', 'Sem riscos, bateria a 100%', 6, 1);		# 2 - Persona 6: Canon EOS R50, 3 dias x 15.00
insert into reserva (res_preco_total, res_data_inicio, res_data_fim, res_token_levantamento, res_token_devolucao, res_estado_ao_levantar, res_estado_ao_devolver, res_uti_id, res_dis_id) values (25.00, '2026-09-26', '2026-09-27', '74d9d863e4e0e413efe96a65501fe4481136fe05a9bf548a925ec1f8c5cfa28e', '6689fe172c7acbce6e13187c20d676f8672aae10447b4ee2666cd5a53cd323e4', 'Muito bom estado', 'Muito bom estado', 1, 4);		# 3 - Persona 1: JBL PartyBox 310, 2 dias x 12.50
insert into reserva (res_preco_total, res_data_inicio, res_data_fim, res_token_levantamento, res_token_devolucao, res_estado_ao_levantar, res_estado_ao_devolver, res_uti_id, res_dis_id) values (20.00, '2026-10-03', '2026-10-04', '69afeadf11c6f8407edf32ac2af8d9b223a83c7d8e8aa7014553f6304ae99dfc', '99c8855ebc68691b25537bdbcb96dac055a9c04d67a7793feb28dc3d76329890', 'Bom estado, 2 comandos', 'Bom estado, 2 comandos', 5, 6);		# 4 - Persona 5: Sony PlayStation 5, 2 dias x 10.00
insert into reserva (res_preco_total, res_data_inicio, res_data_fim, res_token_levantamento, res_token_devolucao, res_estado_ao_levantar, res_estado_ao_devolver, res_uti_id, res_dis_id) values (25.00, '2026-10-10', '2026-10-11', '0052abed57683f47d5ecf02dcd14eb0f8220fcf4cf7d43848adf81e06e0adcef', 'f0f9f1eb0280579d4029039a8c2020df5ae4e8d2cb2bc9f61d66db26bc762570', 'Muito bom estado', 'Muito bom estado', 5, 4);		# 5 - Persona 5: JBL PartyBox 310, 2 dias x 12.50
insert into reserva (res_preco_total, res_data_inicio, res_data_fim, res_token_levantamento, res_token_devolucao, res_estado_ao_levantar, res_estado_ao_devolver, res_uti_id, res_dis_id) values (90.00, '2026-10-15', '2026-10-17', '6d228500f1a9ba5241766edf9d4e34e8353525de98f58d24bd3f85871bbf2de1', '83ab308efeebdafcc6b6a6ad3bb46c3be0e8be01941eedb7c88982591e7ae4ec', 'Como novo, 3 baterias carregadas', 'Como novo, 3 baterias carregadas', 6, 3);		# 6 - Persona 6: DJI Mini 4 Pro, 3 dias x 30.00
insert into reserva (res_preco_total, res_data_inicio, res_data_fim, res_token_levantamento, res_token_devolucao, res_estado_ao_levantar, res_estado_ao_devolver, res_uti_id, res_dis_id) values (16.00, '2026-10-17', '2026-10-18', '8998a837396a6bb07f2d1cb9ab81b9892d45ab6f4e4694e25502bc010b2ce41e', '44fac408344b2be08c854eff16a80763bc3103326fed3192183976257bdb5482', 'Muito bom estado, com estojo', 'Muito bom estado, com estojo', 5, 7);		# 7 - Persona 5: Nintendo Switch OLED, 2 dias x 8.00
insert into reserva (res_preco_total, res_data_inicio, res_data_fim, res_token_levantamento, res_token_devolucao, res_estado_ao_levantar, res_estado_ao_devolver, res_uti_id, res_dis_id) values (105.00, '2026-10-19', '2026-10-25', '667b9e93344a74a795cdafa602b647e50a85814e1e70a80a6ec5f183e2584575', '861edfce7bde1415c73f320fcbc91433f8c22e73f8ec6ebaeeec1fa63b3c4fc8', 'Bom estado, com Apple Pencil', 'Bom estado, com Apple Pencil', 7, 10);		# 8 - Persona 7: Apple iPad Pro 11", 7 dias x 15.00
insert into reserva (res_preco_total, res_data_inicio, res_data_fim, res_token_levantamento, res_token_devolucao, res_estado_ao_levantar, res_estado_ao_devolver, res_uti_id, res_dis_id) values (20.00, '2026-10-24', '2026-10-25', '87c3542ed9fa41e87081d4edf1333f5cfd73a634cdae1e6cb20b1a9fd21962ab', '7e42e0851889ac594c7a42fc3e8927df240b010102d58c59e90b5579d0809dda', 'Bom estado, 2 comandos', 'Bom estado, 2 comandos', 5, 6);		# 9 - Persona 5: Sony PlayStation 5, 2 dias x 10.00
insert into reserva (res_preco_total, res_data_inicio, res_data_fim, res_token_levantamento, res_token_devolucao, res_estado_ao_levantar, res_estado_ao_devolver, res_uti_id, res_dis_id) values (100.00, '2026-10-26', '2026-10-30', '9b29880407282cc46f28e70d9cb5b43c04b8ef1dd86f143811fd997a5f18e156', 'f63bfda58e2f22459861387bf451b10cdad31cddd76914cac1a2e632783e84fa', 'Muito bom estado, bateria a 100%', 'Muito bom estado, bateria a 100%', 3, 9);		# 10 - Persona 3: Apple MacBook Air M2, 5 dias x 20.00
insert into reserva (res_preco_total, res_data_inicio, res_data_fim, res_token_levantamento, res_token_devolucao, res_estado_ao_levantar, res_estado_ao_devolver, res_uti_id, res_dis_id) values (36.00, '2026-10-31', '2026-11-01', 'd2f92f6ce44029f4f45d7b5f44b53c5c496377d97d90c93441b83f2989147d68', '7b45d7c6dc77ebfffc04ed05bc724205a380e50a5ce77842f2e928d732fe56db', null, null, 5, 11);		# 11 - Persona 5: Epson EF-12, 2 dias x 18.00
insert into reserva (res_preco_total, res_data_inicio, res_data_fim, res_token_levantamento, res_token_devolucao, res_estado_ao_levantar, res_estado_ao_devolver, res_uti_id, res_dis_id) values (24.00, '2026-11-07', '2026-11-08', '8e700f8df2452c6e9ab1039e408b2363b4f9d2e7ea72e8adad0ae83c0e6542b6', '0add8bdd5957aafb5434edde8d370f5c96fb69f6217b2b35eabc78b60c4f1755', 'Como novo', 'Como novo', 5, 8);		# 12 - Persona 5: Meta Quest 3, 2 dias x 12.00
insert into reserva (res_preco_total, res_data_inicio, res_data_fim, res_token_levantamento, res_token_devolucao, res_estado_ao_levantar, res_estado_ao_devolver, res_uti_id, res_dis_id) values (36.00, '2026-11-07', '2026-11-08', 'f6670f81f1e73aba23df5a04330b7f5e479ca4b9c682929e879ee23d66890344', 'e3d59ee5367b555c3722314e09abea0c689f0f0f52b277083e6f6f09f2e73842', 'Muito bom estado', 'Muito bom estado', 1, 11);		# 13 - Persona 1: Epson EF-12, 2 dias x 18.00
insert into reserva (res_preco_total, res_data_inicio, res_data_fim, res_token_levantamento, res_token_devolucao, res_estado_ao_levantar, res_estado_ao_devolver, res_uti_id, res_dis_id) values (80.00, '2026-11-09', '2026-11-12', 'a1c9fb36415dba4ac39cd936790be1727f3a1f8e0634a252368acbdcbfec699e', 'f5b738b8c3a15f9d81694ffaf96cb8fcb60f501ed266ceb8e49538ca27acf695', 'Muito bom estado, bateria a 100%', 'Muito bom estado, bateria a 100%', 6, 9);		# 14 - Persona 6: Apple MacBook Air M2, 4 dias x 20.00
insert into reserva (res_preco_total, res_data_inicio, res_data_fim, res_token_levantamento, res_token_devolucao, res_estado_ao_levantar, res_estado_ao_devolver, res_uti_id, res_dis_id) values (20.00, '2026-11-14', '2026-11-15', '03de2d04482bf0b1142dd6a0a37ee9024dfb656d6a428087da14cd381830fd0c', 'cb5ebe8a1e21027c78fea7850cdf77c5a79d9dab380fdae7afb81156b163df10', 'Bom estado, 2 comandos', 'Bom estado, 2 comandos', 5, 6);		# 15 - Persona 5: Sony PlayStation 5, 2 dias x 10.00
insert into reserva (res_preco_total, res_data_inicio, res_data_fim, res_token_levantamento, res_token_devolucao, res_estado_ao_levantar, res_estado_ao_devolver, res_uti_id, res_dis_id) values (25.00, '2026-11-21', '2026-11-22', '425c59b91312456ca55664acff2405e536cab779f2501084e6f3cd8d304604ac', '08ac7e3bf813280e11887d7a81889e03d711ee084a744415ac0dafc7c7618ada', 'Muito bom estado', 'Muito bom estado', 5, 4);		# 16 - Persona 5: JBL PartyBox 310, 2 dias x 12.50
insert into reserva (res_preco_total, res_data_inicio, res_data_fim, res_token_levantamento, res_token_devolucao, res_estado_ao_levantar, res_estado_ao_devolver, res_uti_id, res_dis_id) values (210.00, '2026-11-23', '2026-11-29', 'c402605cbb098bfb4788c5a3f3908699b75d4102dcc70be9b25cc03ad4bc24e8', '264e52ad12e476955733b2fcc835d89947290e6734efd6b19fce8c11f9586581', 'Como novo, 3 baterias carregadas', 'Uma das baterias com pouca autonomia', 7, 3);		# 17 - Persona 7: DJI Mini 4 Pro, 7 dias x 30.00
insert into reserva (res_preco_total, res_data_inicio, res_data_fim, res_token_levantamento, res_token_devolucao, res_estado_ao_levantar, res_estado_ao_devolver, res_uti_id, res_dis_id) values (16.00, '2026-11-28', '2026-11-29', 'e893d17391996d72c592b57166b8f77219840d3f674d2c02f1a0bf24355de26a', '1a4f221aae3057a26af2a0a7286fa6e3ae526af34de225f9697a7e8fcde2b7be', 'Muito bom estado, com estojo', 'Muito bom estado, com estojo', 5, 7);		# 18 - Persona 5: Nintendo Switch OLED, 2 dias x 8.00
insert into reserva (res_preco_total, res_data_inicio, res_data_fim, res_token_levantamento, res_token_devolucao, res_estado_ao_levantar, res_estado_ao_devolver, res_uti_id, res_dis_id) values (20.00, '2026-12-05', '2026-12-06', '8a4befc570b3c72bef5f7e197c2c31803787cb800eab4e6bcd670124eeb920d4', '831fc40044a7c6d7b246cb7e327d4c6685359e568473f37c43fa081896ef4b85', 'Bom estado, 2 comandos', 'Bom estado, 2 comandos', 5, 6);		# 19 - Persona 5: Sony PlayStation 5, 2 dias x 10.00
insert into reserva (res_preco_total, res_data_inicio, res_data_fim, res_token_levantamento, res_token_devolucao, res_estado_ao_levantar, res_estado_ao_devolver, res_uti_id, res_dis_id) values (30.00, '2026-12-10', '2026-12-11', '110395410ee07d228d294de2af0007082b248f6d94bc7dcf8af2ebe7321e81fa', 'a7dcea70635b2b711857fa8e35132eff9a6c2f1c400c660883beb970e6097a77', null, null, 3, 1);		# 20 - Persona 3: Canon EOS R50, 2 dias x 15.00
insert into reserva (res_preco_total, res_data_inicio, res_data_fim, res_token_levantamento, res_token_devolucao, res_estado_ao_levantar, res_estado_ao_devolver, res_uti_id, res_dis_id) values (36.00, '2026-12-12', '2026-12-13', 'a1d7ba283317edccd584c4bed94ad30564dcb0aa1b3fb94851616471cd5e1a6c', 'a0733c35ca05c0ed5b5e0e338cba526cf7c383eab45028262931cfb41cb14ead', null, null, 5, 11);		# 21 - Persona 5: Epson EF-12, 2 dias x 18.00
insert into reserva (res_preco_total, res_data_inicio, res_data_fim, res_token_levantamento, res_token_devolucao, res_estado_ao_levantar, res_estado_ao_devolver, res_uti_id, res_dis_id) values (15.00, '2026-12-18', '2026-12-20', '3a5a6fe9fcca14f8ea1d3d4ea571f53705db08a3716d57b7c80ff63951c845fe', '4ff2f83b3eeb1743689013af1330e18c8bc71164ab09cf0f0e86037a480df9f5', null, null, 6, 5);		# 22 - Persona 6: Bose QuietComfort 45, 3 dias x 5.00
insert into reserva (res_preco_total, res_data_inicio, res_data_fim, res_token_levantamento, res_token_devolucao, res_estado_ao_levantar, res_estado_ao_devolver, res_uti_id, res_dis_id) values (84.00, '2026-12-21', '2026-12-27', 'cbf3610022717093f9e52ddeafc03564f346c0c042e12dff8682fcd32066be1e', '53120c8984fcb86a1ba08c2726dc7527b18561e526ec0fbb02b63779d2e66c2d', null, null, 7, 8);		# 23 - Persona 7: Meta Quest 3, 7 dias x 12.00

insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-09-01 10:16:00', 1, 1);		# reserva 1: pendente
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-09-02 18:21:00', 1, 2);		# reserva 1: confirmada
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-09-07 10:00:00', 1, 3);		# reserva 1: em_curso
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-09-13 10:17:00', 2, 1);		# reserva 2: pendente
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-09-13 19:00:00', 1, 4);		# reserva 1: concluida
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-09-14 18:22:00', 2, 2);		# reserva 2: confirmada
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-09-19 10:00:00', 2, 3);		# reserva 2: em_curso
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-09-20 10:18:00', 3, 1);		# reserva 3: pendente
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-09-21 18:23:00', 3, 2);		# reserva 3: confirmada
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-09-21 19:00:00', 2, 4);		# reserva 2: concluida
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-09-26 10:00:00', 3, 3);		# reserva 3: em_curso
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-09-27 10:19:00', 4, 1);		# reserva 4: pendente
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-09-27 19:00:00', 3, 4);		# reserva 3: concluida
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-09-28 18:24:00', 4, 2);		# reserva 4: confirmada
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-10-03 10:00:00', 4, 3);		# reserva 4: em_curso
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-10-04 10:20:00', 5, 1);		# reserva 5: pendente
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-10-04 19:00:00', 4, 4);		# reserva 4: concluida
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-10-05 18:25:00', 5, 2);		# reserva 5: confirmada
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-10-09 10:21:00', 6, 1);		# reserva 6: pendente
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-10-10 10:00:00', 5, 3);		# reserva 5: em_curso
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-10-10 18:26:00', 6, 2);		# reserva 6: confirmada
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-10-11 10:22:00', 7, 1);		# reserva 7: pendente
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-10-11 19:00:00', 5, 4);		# reserva 5: concluida
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-10-12 18:27:00', 7, 2);		# reserva 7: confirmada
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-10-13 10:23:00', 8, 1);		# reserva 8: pendente
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-10-14 18:28:00', 8, 2);		# reserva 8: confirmada
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-10-15 10:00:00', 6, 3);		# reserva 6: em_curso
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-10-17 10:00:00', 7, 3);		# reserva 7: em_curso
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-10-17 19:00:00', 6, 4);		# reserva 6: concluida
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-10-18 10:24:00', 9, 1);		# reserva 9: pendente
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-10-18 19:00:00', 7, 4);		# reserva 7: concluida
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-10-19 10:00:00', 8, 3);		# reserva 8: em_curso
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-10-19 18:29:00', 9, 2);		# reserva 9: confirmada
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-10-20 10:25:00', 10, 1);		# reserva 10: pendente
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-10-21 18:30:00', 10, 2);		# reserva 10: confirmada
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-10-24 10:00:00', 9, 3);		# reserva 9: em_curso
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-10-25 10:26:00', 11, 1);		# reserva 11: pendente
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-10-25 19:00:00', 8, 4);		# reserva 8: concluida
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-10-25 19:00:00', 9, 4);		# reserva 9: concluida
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-10-26 10:00:00', 10, 3);		# reserva 10: em_curso
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-10-26 18:31:00', 11, 2);		# reserva 11: confirmada
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-10-30 19:00:00', 10, 4);		# reserva 10: concluida
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-10-30 21:30:00', 11, 5);		# reserva 11: cancelada
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-11-01 10:27:00', 12, 1);		# reserva 12: pendente
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-11-01 10:28:00', 13, 1);		# reserva 13: pendente
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-11-02 18:32:00', 12, 2);		# reserva 12: confirmada
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-11-02 18:33:00', 13, 2);		# reserva 13: confirmada
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-11-03 10:29:00', 14, 1);		# reserva 14: pendente
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-11-04 18:34:00', 14, 2);		# reserva 14: confirmada
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-11-07 10:00:00', 12, 3);		# reserva 12: em_curso
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-11-07 10:00:00', 13, 3);		# reserva 13: em_curso
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-11-08 10:30:00', 15, 1);		# reserva 15: pendente
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-11-08 19:00:00', 12, 4);		# reserva 12: concluida
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-11-08 19:00:00', 13, 4);		# reserva 13: concluida
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-11-09 10:00:00', 14, 3);		# reserva 14: em_curso
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-11-09 18:35:00', 15, 2);		# reserva 15: confirmada
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-11-12 19:00:00', 14, 4);		# reserva 14: concluida
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-11-14 10:00:00', 15, 3);		# reserva 15: em_curso
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-11-15 10:31:00', 16, 1);		# reserva 16: pendente
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-11-15 19:00:00', 15, 4);		# reserva 15: concluida
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-11-16 18:36:00', 16, 2);		# reserva 16: confirmada
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-11-17 10:32:00', 17, 1);		# reserva 17: pendente
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-11-18 18:37:00', 17, 2);		# reserva 17: confirmada
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-11-21 10:00:00', 16, 3);		# reserva 16: em_curso
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-11-22 10:33:00', 18, 1);		# reserva 18: pendente
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-11-22 19:00:00', 16, 4);		# reserva 16: concluida
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-11-23 10:00:00', 17, 3);		# reserva 17: em_curso
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-11-23 18:38:00', 18, 2);		# reserva 18: confirmada
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-11-28 10:00:00', 18, 3);		# reserva 18: em_curso
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-11-29 10:34:00', 19, 1);		# reserva 19: pendente
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-11-29 19:00:00', 17, 4);		# reserva 17: concluida
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-11-29 19:00:00', 18, 4);		# reserva 18: concluida
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-11-30 18:39:00', 19, 2);		# reserva 19: confirmada
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-12-04 10:35:00', 20, 1);		# reserva 20: pendente
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-12-05 10:00:00', 19, 3);		# reserva 19: em_curso
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-12-05 18:40:00', 20, 2);		# reserva 20: confirmada
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-12-06 10:36:00', 21, 1);		# reserva 21: pendente
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-12-06 19:00:00', 19, 4);		# reserva 19: concluida
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-12-07 18:41:00', 21, 2);		# reserva 21: confirmada
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-12-12 10:37:00', 22, 1);		# reserva 22: pendente
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-12-15 10:38:00', 23, 1);		# reserva 23: pendente
insert into reservaestado (ree_datahora, ree_res_id, ree_est_id) values ('2026-12-16 18:43:00', 23, 2);		# reserva 23: confirmada

insert into rating (rat_valor, rat_comentario, rat_data, rat_uti_id, rat_dis_id) values (5, 'Excelente, estava tudo como descrito.', '2026-09-14', 7, 2);		# reserva 1
insert into rating (rat_valor, rat_comentario, rat_data, rat_uti_id, rat_dis_id) values (5, 'Excelente, estava tudo como descrito.', '2026-09-22', 6, 1);		# reserva 2
insert into rating (rat_valor, rat_comentario, rat_data, rat_uti_id, rat_dis_id) values (5, 'Excelente, estava tudo como descrito.', '2026-09-28', 1, 4);		# reserva 3
insert into rating (rat_valor, rat_comentario, rat_data, rat_uti_id, rat_dis_id) values (5, 'Excelente, estava tudo como descrito.', '2026-10-05', 5, 6);		# reserva 4
insert into rating (rat_valor, rat_comentario, rat_data, rat_uti_id, rat_dis_id) values (5, 'Excelente, estava tudo como descrito.', '2026-10-12', 5, 4);		# reserva 5
insert into rating (rat_valor, rat_comentario, rat_data, rat_uti_id, rat_dis_id) values (4, 'Muito bom, recomendo.', '2026-10-18', 6, 3);		# reserva 6
insert into rating (rat_valor, rat_comentario, rat_data, rat_uti_id, rat_dis_id) values (4, 'Muito bom, recomendo.', '2026-10-19', 5, 7);		# reserva 7
insert into rating (rat_valor, rat_comentario, rat_data, rat_uti_id, rat_dis_id) values (4, 'Muito bom, recomendo.', '2026-10-26', 7, 10);		# reserva 8
insert into rating (rat_valor, rat_comentario, rat_data, rat_uti_id, rat_dis_id) values (5, 'Excelente, estava tudo como descrito.', '2026-10-26', 5, 6);		# reserva 9
insert into rating (rat_valor, rat_comentario, rat_data, rat_uti_id, rat_dis_id) values (5, 'Excelente, estava tudo como descrito.', '2026-10-31', 3, 9);		# reserva 10
insert into rating (rat_valor, rat_comentario, rat_data, rat_uti_id, rat_dis_id) values (4, 'Muito bom, recomendo.', '2026-11-09', 5, 8);		# reserva 12
insert into rating (rat_valor, rat_comentario, rat_data, rat_uti_id, rat_dis_id) values (4, 'Muito bom, recomendo.', '2026-11-09', 1, 11);		# reserva 13
insert into rating (rat_valor, rat_comentario, rat_data, rat_uti_id, rat_dis_id) values (5, 'Excelente, estava tudo como descrito.', '2026-11-13', 6, 9);		# reserva 14
insert into rating (rat_valor, rat_comentario, rat_data, rat_uti_id, rat_dis_id) values (5, 'Excelente, estava tudo como descrito.', '2026-11-16', 5, 6);		# reserva 15
insert into rating (rat_valor, rat_comentario, rat_data, rat_uti_id, rat_dis_id) values (4, 'Muito bom, recomendo.', '2026-11-23', 5, 4);		# reserva 16
insert into rating (rat_valor, rat_comentario, rat_data, rat_uti_id, rat_dis_id) values (3, 'Funcionou bem, mas uma das baterias durava pouco.', '2026-11-30', 7, 3);		# reserva 17
insert into rating (rat_valor, rat_comentario, rat_data, rat_uti_id, rat_dis_id) values (5, 'Excelente, estava tudo como descrito.', '2026-11-30', 5, 7);		# reserva 18
insert into rating (rat_valor, rat_comentario, rat_data, rat_uti_id, rat_dis_id) values (5, 'Excelente, estava tudo como descrito.', '2026-12-07', 5, 6);		# reserva 19

commit;
