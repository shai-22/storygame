import 'package:flutter/material.dart';
import 'screens/interaction_barrier.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MaterialApp(
    home: InteractionBarrier(),
    debugShowCheckedModeBanner: false,
  ));
}
