import 'package:cloudwalk_teste/helpers/getit_registration.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:provider/provider.dart';

import 'features/spending_tracking/spending_tracking.dart';

void main() {
  DependencyInjectionGI.registerGeItClasses();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<SpendingTrackingViewModel>(
          create: (_) => GetIt.I.get<SpendingTrackingViewModel>(),
        ),
      ],
      child: MaterialApp(
        title: 'CloudWalk Test',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const SpendingTrackingView(),
      ),
    );
  }
}
