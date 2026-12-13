import 'package:flutter/material.dart';
import 'package:share_it/app_scope.dart';
import 'package:share_it/data/api_client.dart' show ApiException;
import 'package:share_it/screens/forgot_password_screen.dart';
import 'package:share_it/theme/app_text.dart';
import 'package:share_it/widgets/app_buttons.dart';
import 'package:share_it/widgets/app_fields.dart';
import 'package:share_it/widgets/messages.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool loading = false;
  bool rememberEmail = true;
  bool started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Preenche o email guardado da última vez (shared_preferences).
    if (!started) {
      started = true;
      final saved = AppScope.of(context).settings.rememberedEmail;
      if (saved != null) emailController.text = saved;
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> forgotPassword() async {
    final email = await Navigator.push<String>(
      context,
      MaterialPageRoute<String>(
        builder: (context) =>
            ForgotPasswordScreen(initialEmail: emailController.text.trim()),
      ),
    );
    if (!mounted || email == null) return;
    emailController.text = email;
    passwordController.clear();
    showSuccess(context, 'Palavra-passe alterada. Já pode entrar.');
  }

  Future<void> submit() async {
    if (!formKey.currentState!.validate() || loading) return;
    setState(() => loading = true);
    final scope = AppScope.of(context);
    final email = emailController.text.trim();
    try {
      await scope.auth.login(email, passwordController.text);
      await scope.settings.rememberEmail(rememberEmail ? email : null);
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
      appBar: AppBar(title: const Text('Iniciar sessão')),
      body: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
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
              validator: (value) {
                if (value == null || value.length < 6) {
                  return 'A palavra-passe tem pelo menos 6 caracteres.';
                }
                return null;
              },
            ),
            CheckboxListTile(
              value: rememberEmail,
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              title: const Text('Lembrar o meu email neste telemóvel'),
              onChanged: (value) {
                setState(() => rememberEmail = value == true);
              },
            ),
            const Text(
              'Contas já na base: email registado e palavra-passe 123456.',
              style: AppText.caption,
            ),
            TextButton(
              onPressed: forgotPassword,
              child: const Text('Esqueci-me da palavra-passe'),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomActions(
        children: [
          PrimaryButton(label: 'Entrar', onPressed: submit, loading: loading),
        ],
      ),
    );
  }
}
