import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Calculator(),
  ));
}

class Calculator extends StatefulWidget {
  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  String display = '0';
  double? firstNumber;
  String? operator;
  bool newNumber = true;

  void calculate(String value) {
    setState(() {
      if (value == 'AC') {
        display = '0';
        firstNumber = null;
        operator = null;
        newNumber = true;
      }
      else if (value == '+/-') {
        if (display != '0') {
          display = display.startsWith('-')
              ? display.substring(1)
              : '-$display';
        }
      }
      else if (value == '%') {
        display = (double.parse(display) / 100).toString();
      }
      else if (['+', '-', '×', '÷'].contains(value)) {
        firstNumber = double.parse(display);
        operator = value;
        newNumber = true;
      }
      else if (value == '=') {
        if (firstNumber != null && operator != null) {
          double secondNumber = double.parse(display);
          double result = 0;

          if (operator == '+') {
            result = firstNumber! + secondNumber;
          } else if (operator == '-') {
            result = firstNumber! - secondNumber;
          } else if (operator == '×') {
            result = firstNumber! * secondNumber;
          } else if (operator == '÷') {
            result = secondNumber != 0
                ? firstNumber! / secondNumber
                : 0;
          }

          display = result.toString();
          firstNumber = null;
          operator = null;
          newNumber = true;
        }
      }
      else {
        if (newNumber || display == '0') {
          display = value == '.' ? '0.' : value;
          newNumber = false;
        } else if (value != '.' || !display.contains('.')) {
          display += value;
        }
      }
    });
  }

  Widget button(String text, Color color, Color textColor,
      {int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: EdgeInsets.all(5),
        child: ElevatedButton(
          onPressed: () => calculate(text),
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: textColor,
            shape: CircleBorder(),
            padding: EdgeInsets.all(20),
          ),
          child: Text(
            text,
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 3,
              child: Container(
                alignment: Alignment.bottomRight,
                padding: EdgeInsets.all(25),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  reverse: true,
                  child: Text(
                    display,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 55,
                    ),
                  ),
                ),
              ),
            ),

            Expanded(
              flex: 5,
              child: Column(
                children: [
                  Row(children: [
                    button('AC', Colors.grey.shade300, Colors.black),
                    button('+/-', Colors.grey.shade300, Colors.black),
                    button('%', Colors.grey.shade300, Colors.black),
                    button('÷', Colors.orange, Colors.white),
                  ]),

                  Row(children: [
                    button('7', Color(0xFF292329), Colors.white),
                    button('8', Color(0xFF292329), Colors.white),
                    button('9', Color(0xFF292329), Colors.white),
                    button('×', Colors.orange, Colors.white),
                  ]),

                  Row(children: [
                    button('4', Color(0xFF292329), Colors.white),
                    button('5', Color(0xFF292329), Colors.white),
                    button('6', Color(0xFF292329), Colors.white),
                    button('-', Colors.orange, Colors.white),
                  ]),

                  Row(children: [
                    button('1', Color(0xFF292329), Colors.white),
                    button('2', Color(0xFF292329), Colors.white),
                    button('3', Color(0xFF292329), Colors.white),
                    button('+', Colors.orange, Colors.white),
                  ]),

                  Row(children: [
                    button('0', Color(0xFF292329), Colors.white, flex: 2),
                    button('.', Color(0xFF292329), Colors.white),
                    button('=', Colors.orange, Colors.white),
                  ]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}