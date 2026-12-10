import 'package:flutter_application_1/app/app_routes.dart';
import 'package:flutter_application_1/app/app_theme.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyPaws',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      initialRoute: AppRoutes.initial,
      routes: AppRoutes.routes,
    );
  }
}
