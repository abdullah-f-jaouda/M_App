import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/user_provider.dart';
import 'app_button.dart';

class AuthForm extends StatefulWidget {
  const AuthForm({super.key, this.signUp = false});
  final bool signUp;
  @override
  State<AuthForm> createState() => _AuthFormState();
}

class _AuthFormState extends State<AuthForm> {
  final email = TextEditingController();
  final password = TextEditingController();
  final name = TextEditingController();
  @override
  void dispose() {
    email.dispose();
    password.dispose();
    name.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final auth = context.read<UserProvider>();
    await auth.authenticate(
      email.text,
      password.text,
      signUp: widget.signUp,
      name: name.text,
    );
    if (mounted && widget.signUp && auth.user != null) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<UserProvider>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (widget.signUp) ...[
          TextField(
            controller: name,
            decoration: InputDecoration(
              labelText: 'full_name'.tr(),
              prefixIcon: const Icon(Icons.person_outline),
            ),
          ),
          const SizedBox(height: 16),
        ],
        TextField(
          controller: email,
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(
            labelText: 'email'.tr(),
            prefixIcon: const Icon(Icons.mail_outline),
          ),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: password,
          obscureText: true,
          decoration: InputDecoration(
            labelText: 'password'.tr(),
            prefixIcon: const Icon(Icons.lock_outline),
          ),
        ),
        if (auth.error != null) ...[
          const SizedBox(height: 12),
          Text(
            auth.error!.tr(),
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
        ],
        const SizedBox(height: 24),
        if (auth.loading)
          const Center(child: CircularProgressIndicator())
        else
          AppButton(
            label: (widget.signUp ? 'create_account' : 'login').tr(),
            onPressed: _submit,
          ),
      ],
    );
  }
}
