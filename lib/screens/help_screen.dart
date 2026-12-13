import 'package:flutter/material.dart';
import 'package:share_it/theme/app_text.dart';

/// Perguntas frequentes. Os dados estão numa lista e o ecrã é
/// construído a partir dela com ListView.builder.
class HelpQuestion {
  final String question;
  final String answer;

  const HelpQuestion(this.question, this.answer);
}

const helpQuestions = [
  HelpQuestion(
    'Como alugo um aparelho?',
    'No Explorar, abra um aparelho, escolha o primeiro e o último dia no '
        'calendário e toque em «Pedir reserva». O dono tem até 24 h para aceitar.',
  ),
  HelpQuestion(
    'Para que serve o código QR?',
    'No levantamento e na devolução, quem aluga mostra o código e o dono lê-o. '
        'Assim fica registado quando o aparelho mudou de mãos e em que estado.',
  ),
  HelpQuestion(
    'Posso cancelar um pedido?',
    'Sim. Em Reservas → Os meus pedidos, abra o pedido e toque em «Cancelar pedido».',
  ),
  HelpQuestion(
    'Como ponho um aparelho a alugar?',
    'Em Aparelhos → «Adicionar aparelho». Pode guardar um rascunho e acabar mais tarde.',
  ),
  HelpQuestion(
    'Os meus dados ficam visíveis?',
    'Os outros utilizadores só veem o seu nome e a zona aproximada. '
        'Veja mais em Perfil → Privacidade e dados.',
  ),
  HelpQuestion(
    'A lista não mostra as novidades',
    'Puxe a lista para baixo para voltar a pedir os dados ao servidor.',
  ),
];

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ajuda')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: helpQuestions.length,
        itemBuilder: (context, index) {
          final item = helpQuestions[index];
          return Card(
            child: ExpansionTile(
              title: Text(item.question, style: AppText.title3),
              childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              expandedCrossAxisAlignment: CrossAxisAlignment.start,
              children: [Text(item.answer, style: AppText.body)],
            ),
          );
        },
      ),
    );
  }
}
