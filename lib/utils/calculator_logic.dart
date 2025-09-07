import 'package:math_expressions/math_expressions.dart';

class CalculatorLogic {
  String _currentInput = "";
  bool _isError = false;

  String get output => _currentInput.isEmpty ? "0" : _currentInput;

  void input(String value) {
    // Reset input if previous result was error
    if (_isError) {
      _currentInput = "";
      _isError = false;
    }

    if (value == "C") {
      _currentInput = "";
    } else if (value == "=") {
      _calculate();
    } else {
      _currentInput += value;
    }
  }

  void _calculate() {
    try {
      // Replace symbols for parser
      String expr = _currentInput.replaceAll("×", "*").replaceAll("÷", "/");

      Parser p = Parser();
      Expression exp = p.parse(expr);
      ContextModel cm = ContextModel();
      double result = exp.evaluate(EvaluationType.REAL, cm);

      _currentInput = result.toString();
    } catch (e) {
      _currentInput = "Error";
      _isError = true;
    }
  }
}