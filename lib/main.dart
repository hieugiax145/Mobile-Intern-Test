import 'package:flutter/material.dart';
import 'package:intern_test/core/widgets/keyboard_dismiss.dart';
import 'package:intern_test/providers/location_provider.dart';
import 'package:intern_test/screens/search_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => LocationProvider())],
      child: KeyboardDismiss(
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Demo',
          theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)),
          home: SearchScreen(),
        ),
      ),
    );
  }
}
