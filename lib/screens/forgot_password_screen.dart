import 'package:flutter/material.dart';
import 'package:share_it/app_scope.dart';
import 'package:share_it/data/api_client.dart';
import 'package:share_it/theme/app_text.dart';
import 'package:share_it/widgets/app_buttons.dart';
import 'package:share_it/widgets/app_fields.dart';
import 'package:share_it/widgets/messages.dart';

/// Repor a palavra-passe em dois passos: pedir o código e escolher a nova.
/// Devolve o email com Navigator.pop quando a palavra-passe é alterada.
class ForgotPasswordScreen extends StatefulWidget {
  final String initialEmail;

  const ForgotPasswordScreen({super.key, this.initialEmail = ''});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final emailFormKey = GlobalKey<FormState>();
  final resetFormKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final codeController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();
  bool codeSent = false;
  bool loading = false;

  @override
  void initState() {
    super.initState();
    emailController.text = widget.initialEmail;
  }

  @override
  void dispose() {
    emailController.dispose();
    codeController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  Future<void> sendCode() async {
    if (!emailFormKey.currentState!.validate() || loading) return;
    setState(() => loading = true);
    try {
      await AppScope.of(
        context,
      ).auth.requestPasswordReset(emailController.text.trim());
    } on ApiException catch (error) {
      if (!mounted) return;
      setState(() => loading = false);
      showError(context, error.message);
      return;
    }
    if (!mounted) return;
    setState(() {
      loading = false;
      codeSent = true;
    });
    showInfo(context, 'Se o email tiver conta, foi enviado um código.');
  }

  Future<void> reset() async {
    if (!resetFormKey.currentState!.validate() || loading) return;
    setState(() => loading = true);
    final email = emailController.text.trim();
    try {
      await AppScope.of(context).auth.resetPassword(
        email,
        codeController.text.trim(),
        passwordController.text,
      );
    } on ApiException catch (error) {
      if (!mounted) return;
      setState(() => loading = false);
      showError(context, error.message);
      return;
    }
    if (!mounted) return;
    Navigator.pop(context, email);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recuperar palavra-passe')),
      body: codeSent ? buildResetStep() : buildEmailStep(),
      bottomNavigationBar: BottomActions(
        children: [
          codeSent
              ? PrimaryButton(
                  label: 'Guardar palavra-passe',
                  loading: loading,
                  onPressed: reset,
                )
              : PrimaryButton(
                  label: 'Enviar código',
                  loading: loading,
                  onPressed: sendCode,
                ),
        ],
      ),
    );
  }

  Widget buildEmailStep() {
    return Form(
      key: emailFormKey,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Passo 1 de 2', style: AppText.title2),
          const SizedBox(height: 8),
          const Text(
            'Escreva o email da conta. Vamos enviar um código de 6 números.',
            style: AppText.body,
          ),
          const SizedBox(height: 16),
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
        ],
      ),
    );
  }

  Widget buildResetStep() {
    return Form(
      key: resetFormKey,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Passo 2 de 2', style: AppText.title2),
          const SizedBox(height: 8),
          Text(
            'Escreva o código enviado para ${emailController.text.trim()} '
            'e a nova palavra-passe. O código vale 15 minutos.',
            style: AppText.body,
          ),
          const SizedBox(height: 16),
          AppTextField(
            label: 'Código',
            controller: codeController,
            keyboardType: TextInputType.number,
            hint: 'Ex.: 123456',
            validator: (value) {
              final code = value?.trim() ?? '';
              if (code.length != 6 || int.tryParse(code) == null) {
                return 'O código tem 6 números.';
              }
              return null;
            },
          ),
          AppTextField(
            label: 'Nova palavra-passe',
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
          AppTextField(
            label: 'Repetir a palavra-passe',
            controller: confirmController,
            obscureText: true,
            validator: (value) {
              if (value != passwordController.text) {
                return 'As palavras-passe não são iguais.';
              }
              return null;
            },
          ),
          TextButton(
            onPressed: loading
                ? null
                : () => setState(() {
                    codeSent = false;
                    codeController.clear();
                  }),
            child: const Text('Pedir outro código'),
          ),
        ],
      ),
    );
  }
}
