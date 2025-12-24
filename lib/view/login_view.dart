import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

// login_vewmodel import
import '../viewmodel/login_viewmodel.dart';
import '../core/hive_manager.dart';

// since we are dealing with forms and textfield we we will be using texteditingcontrollers.

class loginView extends ConsumerStatefulWidget {
  const loginView({super.key});
  @override
  _loginViewState createState() => _loginViewState();

  // this is a memory part of login form temproary where _loginViewState will is stroing form data as it is
  // an instance of _loginViewState cause it is mutable.
}

class _loginViewState extends ConsumerState<loginView> {
  // variables for texteditingcontrollers
  final _userNameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _RememberMe = false;
  @override
  void initState() {
    super.initState();
    _RememberMe = HiveManager.getRememberMe();
    if (_RememberMe) {
      _userNameCtrl.text = HiveManager.getUserName();
      _emailCtrl.text = HiveManager.getEmail();
      _passwordCtrl.text = HiveManager.getPassword();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoggedIn = ref.watch(LoginViewModelProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _userNameCtrl,
              decoration: const InputDecoration(labelText: 'Username'),
            ),
            TextField(
              controller: _emailCtrl,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            TextField(
              controller: _passwordCtrl,
              decoration: const InputDecoration(labelText: 'Password'),
              obscureText: true,
            ),
            Row(
              children: [
                Checkbox(
                  value: _RememberMe,
                  onChanged: (value) {
                    setState(() {
                      _RememberMe = value ?? false;
                    });
                  },
                ),
                const Text('Remember Me'),
              ],
            ),
            ElevatedButton(
              onPressed: () async {
                await ref
                    .read(LoginViewModelProvider.notifier)
                    .login(
                      _userNameCtrl.text,
                      _emailCtrl.text,
                      _passwordCtrl.text,
                      _RememberMe,
                    );
                if (mounted && ref.read(LoginViewModelProvider)) {
                  Navigator.pushReplacementNamed(context, '/home');
                }
              },
              child: const Text('Login'),
            ),
          ],
        ),
      ),
    );
  }
}
