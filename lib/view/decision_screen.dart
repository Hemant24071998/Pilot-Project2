import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

//view model
import '../viewmodel/login_viewmodel.dart';
//view
import '../view/login_view.dart';
//main
import '../main.dart';

class DecisionScreen extends ConsumerWidget {
  const DecisionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoggedIn = ref.watch(LoginViewModelProvider);

    if (isLoggedIn) {
      //incase user is logged in
      return const MyHomePage(title: 'Home Page');
    } else {
      // incase useris not logged in
      return const loginView();
    }
  }
}
