import 'package:flutter/material.dart';
import 'package:share_it/theme/app_colors.dart';
import 'package:share_it/theme/app_text.dart';
import 'package:share_it/widgets/app_buttons.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  Future<void> open(String route) async {
    final enteredApp = await Navigator.pushNamed(context, route);
    if (!mounted) return;
    if (enteredApp == true) {
      Navigator.pushNamed(context, '/inicio');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Icon(Icons.share, size: 48, color: Colors.white),
              ),
              const SizedBox(height: 24),
              const Text(
                'Share IT',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
              const Text(
                'Aluguer de dispositivos entre pessoas',
                style: AppText.body,
              ),
              const SizedBox(height: 48),
              PrimaryButton(
                label: 'Criar conta',
                onPressed: () => open('/registo'),
              ),
              const SizedBox(height: 12),
              SecondaryButton(
                label: 'Já tenho conta',
                onPressed: () => open('/login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
