import 'dart:math';
import 'package:math_expressions/math_expressions.dart';

class Calculator {
  String _expression = '';
  String _result = '';

  String get expression => _expression;
  String get result => _result;

  void processInput(String buttonText) {
    if (_result == 'Error') {
      _expression = '';
      _result = '';
    }

    if (buttonText == 'C') {
      _expression = '';
      _result = '';
    } else if (buttonText == '⌫') {
      if (_expression.isNotEmpty) {
        _expression = _expression.substring(0, _expression.length - 1);
      }
    } else if (buttonText == '√') {
      if (_expression.isNotEmpty) {
        try {
          RegExp regex = RegExp(r'([\d\.]+)$');
          String? lastNumberStr = regex.firstMatch(_expression)?.group(0);
          if (lastNumberStr != null) {
            double lastNumber = double.parse(lastNumberStr);
            double sqrtResult = sqrt(lastNumber);
            String newExpression = _expression.substring(0, _expression.length - lastNumberStr.length);
            _expression = '$newExpression${sqrtResult.toStringAsFixed(4).replaceAll(RegExp(r'\.0000$'),'')}';
          }
        } catch (e) {
          _result = 'Error';
        }
      }
    } else if (buttonText == '+/-') {
        if (_expression.isNotEmpty) {
          RegExp regex = RegExp(r'([\d\.]+)$');
          String? lastNumberStr = regex.firstMatch(_expression)?.group(0);
           if (lastNumberStr != null) {
              if (_expression.endsWith(lastNumberStr)) {
                  String pre = _expression.substring(0, _expression.length - lastNumberStr.length);
                  if (pre.endsWith('-')) {
                      _expression = pre.substring(0, pre.length - 1) + lastNumberStr;
                  } else if (pre.endsWith('+')) {
                      _expression = '${pre.substring(0, pre.length - 1)}-$lastNumberStr';
                  } else {
                      _expression = '$pre(-$lastNumberStr)';
                  }
              }
          }
        }
    } else if (buttonText == '=') {
      try {
        if (_expression.isEmpty) return;
        String userExpression = _expression.replaceAll('×', '*').replaceAll('÷', '/');
        
        Parser p = Parser();
        Expression exp = p.parse(userExpression);
        ContextModel cm = ContextModel();
        double eval = exp.evaluate(EvaluationType.REAL, cm);

        _result = eval.toStringAsFixed(eval.truncateToDouble() == eval ? 0 : 4).replaceAll(RegExp(r'\.0000$'),'');
        _expression = _result;

      } catch (e) {
        _result = 'Error';
      }
    } else if (buttonText == '%') {
        if (_expression.isNotEmpty) {
          RegExp regex = RegExp(r'([\d\.]+)$');
          _expression = _expression.replaceAllMapped(regex, (match) {
            double value = double.parse(match.group(0)!);
            return (value / 100).toString();
          });
        }
    } else {
      if (['+', '-', '×', '÷'].contains(buttonText) && _expression.isNotEmpty && ['+', '-', '×', '÷'].contains(_expression.substring(_expression.length-1))) {
        _expression = _expression.substring(0, _expression.length - 1) + buttonText;
      } else {
        _expression += buttonText;
      }
    }
  }
}
