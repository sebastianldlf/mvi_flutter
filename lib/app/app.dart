import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../features/counter/mvi/counter_viewmodel.dart';
import '../features/counter/ui/counter_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CounterViewModel()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter MVI App',
        theme: ThemeData(useMaterial3: true),
        home: const CounterPage(),
      ),
    );
  }
}
