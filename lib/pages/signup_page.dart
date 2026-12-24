import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../widgets/auth_form.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text('create_account'.tr())),
    body: Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'signup_title'.tr(),
                style: Theme.of(context).textTheme.headlineMedium
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              Text('signup_subtitle'.tr()),
              const SizedBox(height: 30),
              const AuthForm(signUp: true),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text('already_have_account'.tr()),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
