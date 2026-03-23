import 'package:flutter/material.dart';
import 'package:month6/injection.dart';
import 'package:month6/main_screen.dart';
import 'package:month6/quiz_screen.dart';

void main() {
  configureDependencies();
  runApp(const MaterialApp(home: HomeScreen()));
}
