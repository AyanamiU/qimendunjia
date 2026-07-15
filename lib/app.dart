import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';
import 'features/home/home_controller.dart';
import 'features/home/home_page.dart';

class QimenApp extends StatelessWidget {
  const QimenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HomeController()..loadInitialState(),
      child: Consumer<HomeController>(
        builder: (context, controller, child) {
          return MaterialApp(
            title: AppConstants.appTitle,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(seedColor: Color(controller.settings.themeSeedColorValue)),
            home: const HomePage(),
          );
        },
      ),
    );
  }
}
