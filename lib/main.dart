import 'package:flutter/material.dart';
import 'package:crud_produto_front/screens/TelaInicial.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return TelaInicial();
  }
}