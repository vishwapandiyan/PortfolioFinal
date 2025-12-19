import 'package:flutter/material.dart';
import 'package:vishwa_pandiyan/routes.dart';
import 'package:url_strategy/url_strategy.dart';
import 'package:vishwa_pandiyan/config/supabase_config.dart';

/// The main entry point of the application.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setPathUrlStrategy();

  // Initialize Supabase
  await SupabaseConfig.initialize();

  runApp(const MyApp());
}

/// The root widget of the application.
class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // Generate routes for navigation
      onGenerateRoute: Routes.generateRoute,
      initialRoute: '/',
    );
  }
}
