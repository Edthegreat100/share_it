import 'package:flutter/material.dart';
import 'package:share_it/app_scope.dart';
import 'package:share_it/data/api_client.dart' show ApiException;
import 'package:share_it/theme/app_colors.dart';
import 'package:share_it/widgets/app_buttons.dart';
import 'package:share_it/widgets/app_fields.dart';
import 'package:share_it/widgets/messages.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool acceptTerms = false;
  bool showTermsError = false;
  bool loading = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> submit() async {
    final fieldsOk = formKey.currentState!.validate();
    setState(() {
      showTermsError = !acceptTerms;
    });
    if (!fieldsOk || !acceptTerms || loading) return;
    setState(() => loading = true);
    final auth = AppScope.of(context).auth;
    try {
      await auth.register(
        nameController.text.trim(),
        emailController.text.trim(),
        passwordController.text,
      );
      if (!mounted) return;
      Navigator.pop(context, true);
    } on ApiException catch (error) {
      if (!mounted) return;
      showError(context, error.message);
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Criar conta')),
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
            AppTextField(
              label: 'Email',
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              hint: 'nome@exemplo.pt',
              validator: (value) {
                if (value == null || !value.contains('@')) {
                  return 'Introduz um email válido.';
                }
                return null;
              },
            ),
            AppTextField(
              label: 'Palavra-passe',
              controller: passwordController,
              obscureText: true,
              helper: 'Pelo menos 6 caracteres.',
              validator: (value) {
                if (value == null || value.length < 6) {
                  return 'A palavra-passe tem pelo menos 6 caracteres.';
                }
                return null;
              },
            ),
            CheckboxListTile(
              value: acceptTerms,
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              onChanged: (value) {
                setState(() {
                  acceptTerms = value == true;
                });
              },
              title: const Text(
                'Aceito que os meus dados sejam usados só para gerir reservas (RGPD). '
                'Posso apagar a conta no Perfil.',
              ),
            ),
            if (showTermsError)
              const Text(
                'Tem de aceitar para criar conta.',
                style: TextStyle(fontSize: 12, color: AppColors.error),
              ),
          ],
        ),
      ),
      bottomNavigationBar: BottomActions(
        children: [
          PrimaryButton(
            label: 'Criar conta',
            onPressed: submit,
            loading: loading,
          ),
        ],
      ),
    );
  }
}
