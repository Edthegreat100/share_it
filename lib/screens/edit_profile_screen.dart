import 'package:flutter/material.dart';
import 'package:share_it/app_scope.dart';
import 'package:share_it/data/api_client.dart';
import 'package:share_it/data/location_service.dart';
import 'package:share_it/data/options.dart';
import 'package:share_it/theme/app_text.dart';
import 'package:share_it/widgets/app_buttons.dart';
import 'package:share_it/widgets/app_fields.dart';
import 'package:share_it/widgets/messages.dart';

/// Formulário para mudar o nome e a zona. Devolve true quando guarda.
class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  String? area;
  bool loading = false;
  bool started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Preenche o formulário uma vez com os dados atuais.
    if (!started) {
      started = true;
      final user = AppScope.of(context).auth.user;
      if (user != null) {
        nameController.text = user.name;
        area = user.area == 'Sem zona definida' ? null : user.area;
      }
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  List<String> get areaOptions {
    final current = area;
    if (current == null || pickupAreas.contains(current)) return pickupAreas;
    return [...pickupAreas, current];
  }

  /// Usa o GPS para escolher a zona mais próxima (a posição não é enviada).
  Future<void> useMyLocation() async {
    final location = AppScope.of(context).location;
    try {
      final nearest = await location.nearestAreaFrom(pickupAreas);
      if (!mounted) return;
      if (nearest == null) {
        showInfo(context, 'Não encontrámos uma zona perto de si.');
        return;
      }
      setState(() => area = nearest);
      showSuccess(context, 'Zona mais próxima: $nearest.');
    } on LocationException catch (error) {
      if (!mounted) return;
      showError(context, error.message);
    }
  }

  Future<void> submit() async {
    if (!formKey.currentState!.validate() || loading) return;
    setState(() => loading = true);
    try {
      await AppScope.of(
        context,
      ).auth.updateProfile(nameController.text.trim(), area ?? '');
    } on ApiException catch (error) {
      if (!mounted) return;
      setState(() => loading = false);
      showError(context, error.message);
      return;
    }
    if (!mounted) return;
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final email = AppScope.of(context).auth.user?.email ?? '';

    return Scaffold(
      appBar: AppBar(title: const Text('Editar perfil')),
      body: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            AppTextField(
              label: 'Nome',
              controller: nameController,
              hint: 'Ex.: Ana Silva',
              validator: (value) {
                if (value == null || value.trim().length < 2) {
                  return 'Introduz o nome (pelo menos 2 letras).';
                }
                return null;
              },
            ),
            AppDropdown(
              // A chave muda com a zona para o dropdown mostrar a que veio do GPS.
              key: ValueKey(area),
              label: 'Zona',
              hint: 'Escolha a sua zona',
              value: area,
              options: areaOptions,
              onChanged: (value) {
                setState(() => area = value);
              },
              validator: (value) => value == null ? 'Escolha a zona.' : null,
            ),
            SecondaryButton(
              label: 'Usar a minha localização',
              onPressed: useMyLocation,
            ),
            const SizedBox(height: 8),
            const Text(
              'A zona serve para calcular a distância aos aparelhos. '
              'Os outros utilizadores não veem a sua morada.',
              style: AppText.caption,
            ),
            const SizedBox(height: 16),
            Text('Email: $email', style: AppText.body),
            const Text(
              'O email não pode ser alterado.',
              style: AppText.caption,
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomActions(
        children: [
          PrimaryButton(label: 'Guardar', onPressed: submit, loading: loading),
        ],
      ),
    );
  }
}
