import 'package:flutter/material.dart';
import './button_values.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String? number1 = ""; // . 0-9
  String? operand = ""; // +,-,*,/
  String? number2 = ""; // . 0-9

  @override
  void initState() {
    super.initState();
    number1 = "";
    operand = "";
    number2 = "";
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // output
            Expanded(
              child: SingleChildScrollView(
                reverse: true,
                child: Container(
                  height: 200,
                  alignment: Alignment.bottomRight,
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    getCompoundString(),
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),

            // buttons
            Wrap(
              children: ButtonValues.buttonValues
                  .map(
                    (value) => SizedBox(
                      width: getBtnWidth(value, screenSize.width),
                      height: screenSize.width / 5,
                      child: buildButton(value),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildButton(value) {
    return Padding(
      padding: const EdgeInsets.all(4),
      child: Material(
        color: getBtnColor(value),
        clipBehavior: Clip.hardEdge,
        shape: OutlineInputBorder(
          borderRadius: BorderRadius.circular(100),
          borderSide: const BorderSide(
            color: Colors.white24,
          ),
        ),
        child: InkWell(
          onTap: () {
            setState(() {
              processInput(value);
            });
          },
          child: Center(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Color getBtnColor(String value) {
    switch (value) {
      case ButtonValues.del:
      case ButtonValues.clr:
        return Colors.blueGrey;
      case ButtonValues.per:
      case ButtonValues.multiply:
      case ButtonValues.add:
      case ButtonValues.subtract:
      case ButtonValues.divide:
      case ButtonValues.calculate:
        return Colors.orange;
      default:
        return Colors.black87;
    }
  }

  double getBtnWidth(String value, double screenWidth) {
    switch (value) {
      case ButtonValues.n0:
        return (screenWidth / 4) * 2;
      default:
        return screenWidth / 4;
    }
  }

  String getCompoundString() {
    String s = "0";

    if (number1 == null || number1 == "") {
      return s;
    } else {
      s = number1 ?? "0";
    }

    if (operand == null || operand == "") {
      return s;
    } else {
      s = "$s$operand";
    }

    if (number2 == null || number2 == "") {
      return s;
    } else {
      s = "$s$number2";
    }

    return s;
  }

  void processInput(value) {
    switch (value) {
      case ButtonValues.clr:
        clearInput();
        return;
      case ButtonValues.del:
        deleteInput();
        return;
      case ButtonValues.n0:
        numberInput("0");
        return;
      case ButtonValues.n1:
        numberInput("1");
        return;
      case ButtonValues.n2:
        numberInput("2");
        return;
      case ButtonValues.n3:
        numberInput("3");
        return;
      case ButtonValues.n4:
        numberInput("4");
        return;
      case ButtonValues.n5:
        numberInput("5");
        return;
      case ButtonValues.n6:
        numberInput("6");
        return;
      case ButtonValues.n7:
        numberInput("7");
        return;
      case ButtonValues.n8:
        numberInput("8");
        return;
      case ButtonValues.n9:
        numberInput("9");
        return;
      case ButtonValues.dot:
        numberInput(".");
        return;
      case ButtonValues.add:
        operandInput("+");
        return;
      case ButtonValues.subtract:
        operandInput("-");
        return;
      case ButtonValues.divide:
        operandInput("/");
        return;
      case ButtonValues.multiply:
        operandInput("*");
        return;
      case ButtonValues.calculate:
        calculateInputs();
        return;
      case ButtonValues.per:
        percentInput();
    }
  }

  void clearInput() {
    setState(() {
      number1 = "";
      operand = "";
      number2 = "";
    });
  }

  void deleteInput() {
    if (number2 != null && number2!.isNotEmpty) {
      number2 = number2!.substring(0, number2!.length - 1);
      return;
    }
    if (operand != null && operand!.isNotEmpty) {
      operand = operand!.substring(0, operand!.length - 1);
      return;
    }
    if (number1 != null && number1!.isNotEmpty) {
      number1 = number1!.substring(0, number1!.length - 1);
      return;
    }
  }

  void numberInput(value) {
    if (operand == null || operand == "") {
      setState(() {
        number1 = '$number1$value';
      });
    } else {
      setState(() {
        number2 = '$number2$value';
      });
    }
  }

  void operandInput(value) {
    setState(() {
      operand = value;
    });
  }

  String calculatePercent(String num) {
    return (double.parse(num) * 100).toString();
  }

  void percentInput() {
    if (number2 != null && number2!.isNotEmpty) {
      // Calculate then convert
      //final String num = calculatePercent(number2!);
      setState(() {
        String num = calculatePercent(number1!);
        number1 = num;
        num = calculatePercent(number2!);
        number2 = num;
        calculateInputs();
        num = calculatePercent(number1!);
        number1 = num;
      });
      return;
    }
    if (operand != null && operand!.isNotEmpty) {
      // Can't do anything
      return;
    }
    if (number1 != null && number1!.isNotEmpty) {
      // Convert first number to a percent
      final String num = calculatePercent(number1!);
      setState(() {
        number1 = num;
      });
      return;
    }
  }

  void calculateInputs() {
    if (number1!.isEmpty || number1 == null) return;
    if (operand!.isEmpty || operand == null) return;
    if (number2!.isEmpty || number2 == null) return;

    final double num1 = double.parse(number1!);
    final double num2 = double.parse(number2!);

    var result = 0.0;
    switch (operand) {
      case "+":
        result = num1 + num2;
        break;
      case "-":
        result = num1 - num2;
        break;
      case "*":
        result = num1 * num2;
        break;
      case "/":
        result = num1 / num2;
        break;
    }

    clearInput();
    setState(() {
      number1 = result.toString();
    });
  }
}
