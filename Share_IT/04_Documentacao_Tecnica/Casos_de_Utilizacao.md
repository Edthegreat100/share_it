# Casos de Utilização (versão final)

## UC1 – Alugar um aparelho (caso principal)

**Ator:** quem aluga · **Pré-condição:** sessão iniciada

1. Abre **Explorar** e vê os aparelhos em lista, em grelha ou no mapa (pode centrar o mapa na sua localização).
2. Filtra por categoria ou distância, ou pesquisa por texto.
3. Abre um aparelho e vê as fotografias, a descrição, o estado, o dono, as opiniões e o calendário.
4. Escolhe o primeiro e o último dia livres e vê o preço total.
5. Pede a reserva (fica **pendente**); o dono aceita (fica **confirmada**).
6. No levantamento mostra o QR Code; o dono lê-o com a câmara e regista o estado do aparelho (fica **em curso**).

**Resultado:** o aparelho é entregue com o estado registado.
**Alternativas:** se houver dias ocupados, a app não deixa pedir; o dono pode recusar; quem pediu pode cancelar enquanto o pedido está pendente.

## UC2 – Publicar um aparelho

**Ator:** dono · **Pré-condição:** sessão iniciada

1. Em **Aparelhos**, toca em **Adicionar aparelho**.
2. Escreve a marca e o modelo, escolhe a categoria e o estado, escreve uma descrição e junta até 5 fotografias (galeria ou câmara).
3. Vê o preço sugerido e define o preço por dia.
4. Escolhe a zona de levantamento e publica.

**Resultado:** o aparelho aparece em «Os meus aparelhos» e fica disponível durante um ano.
**Alternativas:** pode guardar um rascunho no telemóvel e acabar mais tarde; depois de publicado, pode editar ou remover o anúncio (só sem reservas por terminar).

## UC3 – Devolver o aparelho

**Atores:** quem aluga e dono · **Pré-condição:** reserva em curso

1. Quem aluga abre a reserva e toca em **Devolver**; a app pede confirmação.
2. A app mostra o QR Code de devolução, criado pelo servidor.
3. O dono lê o código com a câmara (ou escreve-o) e regista o estado do aparelho.
4. A reserva passa a **concluída**.

**Resultado:** ficam registados o estado na entrega e na devolução.
**Alternativa:** se o código estiver errado, a reserva não muda.

## UC4 – Avaliar um aparelho

**Ator:** quem alugou · **Pré-condição:** reserva concluída e aparelho ainda não avaliado por esta pessoa

1. Abre a reserva concluída e toca em **Avaliar aparelho**.
2. Escolhe de 1 a 5 estrelas e escreve um comentário (opcional).
3. Envia a avaliação.

**Resultado:** a avaliação fica na tabela `rating` e aparece no anúncio (média e opiniões).
**Alternativa:** cada pessoa só avalia cada aparelho uma vez; o dono não avalia o próprio aparelho.

## UC5 – Recuperar a palavra-passe

**Ator:** utilizador sem sessão · **Pré-condição:** tem conta

1. No login, toca em **Esqueci-me da palavra-passe** e escreve o email.
2. Recebe um código de 6 números (nesta versão o email é simulado: o código aparece no terminal da API).
3. Escreve o código e a nova palavra-passe.

**Resultado:** a palavra-passe muda e pode entrar com a nova.
**Alternativa:** se o código estiver errado ou expirado (15 minutos), pede outro código.
