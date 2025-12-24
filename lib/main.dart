import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce/hive.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

// hive manager import
import 'core/hive_manager.dart';
//theme manager import
import 'core/theme_manager.dart';
// import view
import 'view/login_view.dart';

//import viewmodel
import 'viewmodel/login_viewmodel.dart';

// decision screen import
import 'view/decision_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveManager.initHive();
  runApp(const ProviderScope(child: MyApp()));
  // provider scope is like a central locker system that can be accessed by any room in the app (basically a UI screen) and also from outside, like HIVE, FIREBASE, ETC.
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkTheme = ref.watch(themeNotifierProvider);
    return MaterialApp(
      title: 'Theme Demo',
      theme: ThemeManager.getlightTheme(),
      darkTheme: ThemeManager.getdarkTheme(),
      themeMode: isDarkTheme ? ThemeMode.dark : ThemeMode.light,
      home: const DecisionScreen(),
      // routes
      routes: {'/home': (context) => const MyHomePage(title: 'Home Page')},
    );
  }
}

class MyHomePage extends ConsumerWidget {
  const MyHomePage({super.key, required this.title});
  final String title;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeNotifier = ref.read(themeNotifierProvider.notifier);
    // to rebuild UI using bool value
    final isDark = ref.watch(themeNotifierProvider);
    // to clear login data
    final loginNotifier = ref.read(LoginViewModelProvider.notifier);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          title,
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black,
            fontSize: 20,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              themeNotifier.toggleTheme();
            },
            icon: Icon(switch (isDark) {
              true => Icons.wb_sunny,
              false => Icons.nightlight_round,
            }),
          ),
        ],
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            await loginNotifier.logout();
          },
          child: const Text('Logout'),
        ),
      ),
    );
  }
}
