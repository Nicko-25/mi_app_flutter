import 'package:clean_login_app/app/pages/dashboard/dashboard_page.dart';
import 'package:clean_login_app/app/pages/register_user/register_user_controller.dart';
import 'package:clean_login_app/app/pages/splash/splash_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app/pages/login/login_controller.dart';
import 'di/injection_container.dart' as di;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await di.init();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LoginController()),
        ChangeNotifierProvider(create: (_) => RegisterUserController()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Clean Login App',
      home: SplashPage(),
      routes: {'/dashboard': (context) => const DashboardPage()},
    );
  }
}
