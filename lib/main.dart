import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodels/imc_viewmodel.dart';
import 'views/imc_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ImcViewModel()),
      ],
      child: MaterialApp(
        title: 'Calculadora de IMC',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.teal,
          scaffoldBackgroundColor: Colors.grey.shade100,
        ),
        home: ImcView(),
      ),
    );
  }
}
