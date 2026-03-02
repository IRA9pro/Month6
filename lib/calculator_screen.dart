import 'package:flutter/material.dart';
import 'package:month6/ui_colors.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  double paddingSize = 10;

  int x = 0, y = 0, equation = 0;
  String output = '0';

  late Function lastOperator;

  void addition() {
    y = int.parse(output);
    equation = x + y;
    output = equation.toString();
  }

  void subtraction() {
    y = int.parse(output);
    equation = x - y;
    output = equation.toString();
  }

  void multiplication() {
    y = int.parse(output);
    equation = x * y;
    output = equation.toString();
  }

  void division() {
    y = int.parse(output);
    equation = (x / y).toInt();
    output = equation.toString();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          backgroundColor: colorBg,
          body: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              spacing: paddingSize,
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  output,
                  style: TextStyle(
                      fontSize: 50, fontWeight: FontWeight.w800, color: white),
                ),
                Row(
                  spacing: paddingSize,
                  children: [
                    buildButton('C', color: grey, onTap: () {
                      x = 0;
                      y = 0;
                      equation = 0;
                      output = '0';
                      setState(() {});
                    }),
                    buildButton('±', color: grey),
                    buildButton('%', color: grey),
                    buildButton('÷', color: orange, onTap: () {
                      x = int.parse(output);
                      lastOperator = division;
                      output = '0';
                      setState(() {});
                    }),
                  ],
                ),
                Row(
                  spacing: paddingSize,
                  children: [
                    buildButton('7'),
                    buildButton('8'),
                    buildButton('9'),
                    buildButton('×', color: orange, onTap: () {
                      x = int.parse(output);
                      lastOperator = multiplication;
                      output = '0';
                      setState(() {});
                    }),
                  ],
                ),
                Row(
                  spacing: paddingSize,
                  children: [
                    buildButton('4'),
                    buildButton('5'),
                    buildButton('6'),
                    buildButton('-', color: orange, onTap: () {
                      x = int.parse(output);
                      lastOperator = subtraction;
                      output = '0';
                      setState(() {});
                    }),
                  ],
                ),
                Row(
                  spacing: paddingSize,
                  children: [
                    buildButton('1'),
                    buildButton('2'),
                    buildButton('3'),
                    buildButton('+', color: orange, onTap: () {
                      x = int.parse(output);
                      lastOperator = addition;
                      output = '0';
                      setState(() {});
                    }),
                  ],
                ),
                Row(
                  spacing: paddingSize,
                  children: [
                    buildButton('0', width: 180),
                    buildButton('.'),
                    buildButton('=', color: orange, onTap: () {
                      if (lastOperator != null) {
                        lastOperator();
                        setState(() {});
                      }
                    }),
                  ],
                )
              ],
            ),
          )),
    );
  }

  Widget buildButton(String text,
      {Function()? onTap, Color? color, double? width}) {
    return GestureDetector(
      onTap: onTap ??
          () {
            if (output == '0') output = '';
            output += text;
            setState(() {});
          },
      child: Container(
        width: width ?? 85,
        height: 85,
        padding: EdgeInsets.all(5),
        decoration: BoxDecoration(
            color: color ?? blueDark, borderRadius: BorderRadius.circular(24)),
        child: Text(
          text,
          style: TextStyle(fontSize: 30, color: white),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
