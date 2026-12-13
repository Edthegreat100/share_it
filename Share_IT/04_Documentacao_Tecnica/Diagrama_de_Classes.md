# Diagrama de Classes (versão final)

Diagrama conceptual com as classes principais e as relações entre elas. Segue o modelo da base de dados (`create.sql`).

![Diagrama de classes](imagens/diagrama_classes.png)

| Classe | O que representa |
|---|---|
| **Utilizador** | Pessoa registada. Publica aparelhos, faz reservas e avalia aparelhos. |
| **Categoria** | Tipo de aparelho (Fotografia, Gaming, ...). |
| **Dispositivo** | Aparelho publicado. Sabe a condição atual, se está livre num período, o preço e a média das avaliações. |
| **Condicao** | Condição possível de um aparelho (novo, muito bom, bom, usado). |
| **DispCondicao** | Uma linha do histórico da condição de um dispositivo, com a data. |
| **Fotografia** | Imagem de um dispositivo. |
| **Disponibilidade** | Período em que o dono deixa alugar o dispositivo. |
| **Reserva** | Pedido de aluguer. Pode ser aceite, recusada, cancelada e confirmada na entrega e na devolução. |
| **Estado** | Estado possível de uma reserva (pendente, confirmada, em curso, concluída, cancelada, recusada). |
| **ReservaEstado** | Uma linha do histórico do estado de uma reserva, com a data e a hora. |
| **Rating** | Avaliação (1 a 5 e comentário) de um dispositivo por quem o alugou. |

**Relações:** um utilizador tem vários dispositivos, reservas e avaliações; uma categoria tem vários dispositivos; um dispositivo tem várias fotografias, disponibilidades, reservas, avaliações e linhas de histórico da condição. As fotografias, as disponibilidades e os históricos não existem sem o dispositivo ou a reserva (composição). A condição atual e o estado atual são sempre a linha mais recente do histórico.

## Classes da app (Flutter, MVC)

| Camada | Classes |
|---|---|
| Model | `UserProfile`, `DeviceListing`, `DevicePhoto`, `DeviceReview`, `Reservation`, `FavoriteDevice`, `DeviceDraft`, `PickedPhoto` |
| Controller | `AuthController`, `DeviceController`, `ReservationController`, `FavoritesController`, `DraftController`, `SettingsController`, `LocationController` |
| Dados | `ApiClient` (API REST), `LocalDatabase` (SQLite), `PreferencesStore` (shared_preferences), `LocationService` (GPS), `Session` |
| View | ecrãs em `lib/screens/` e componentes reutilizáveis em `lib/widgets/` |
