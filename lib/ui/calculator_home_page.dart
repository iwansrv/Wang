import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../logic/calculator_logic.dart';
import '../providers/theme_provider.dart';
import 'widgets/calculator_button.dart';

class CalculatorHomePage extends StatefulWidget {
  const CalculatorHomePage({super.key});

  @override
  State<CalculatorHomePage> createState() => _CalculatorHomePageState();
}

class _CalculatorHomePageState extends State<CalculatorHomePage> {
  final Calculator _calculator = Calculator();

  void _buttonPressed(String buttonText) {
    setState(() {
      _calculator.processInput(buttonText);
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final theme = Theme.of(context);

    final Color operatorButtonColor = theme.colorScheme.primary;
    final Color specialButtonColor = theme.colorScheme.secondary;
    final Color numberButtonColor = theme.colorScheme.surfaceContainerHighest;
    final Color operatorTextColor = theme.colorScheme.onPrimary;
    final Color specialTextColor = theme.colorScheme.onSecondary;
    final Color numberTextColor = theme.colorScheme.onSurfaceVariant;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculator', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(themeProvider.themeMode == ThemeMode.dark ? Icons.light_mode_outlined : Icons.dark_mode_outlined),
            onPressed: () => themeProvider.toggleTheme(),
            tooltip: 'Toggle Theme',
          ),
          IconButton(
            icon: const Icon(Icons.auto_awesome_outlined),
            onPressed: () => themeProvider.setSystemTheme(),
            tooltip: 'Set System Theme',
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Column(
            children: <Widget>[
              Expanded(
                flex: 2,
                child: Container(
                  alignment: Alignment.bottomRight,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        reverse: true,
                        child: Text(
                          _calculator.expression.isEmpty ? '0' : _calculator.expression,
                          style: theme.textTheme.headlineMedium,
                          maxLines: 1,
                        ),
                      ),
                      const SizedBox(height: 16),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          _calculator.result.isEmpty ? '' : _calculator.result,
                          style: theme.textTheme.displayLarge,
                          maxLines: 1,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                flex: 3,
                child: Column(
                  children: [
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          CalculatorButton(text:'C', backgroundColor: specialButtonColor, textColor: specialTextColor, onPressed: () => _buttonPressed('C')),
                          CalculatorButton(text:'+/-', backgroundColor: numberButtonColor, textColor: numberTextColor, onPressed: () => _buttonPressed('+/-')),
                          CalculatorButton(text:'%', backgroundColor: numberButtonColor, textColor: numberTextColor, onPressed: () => _buttonPressed('%')),
                          CalculatorButton(text:'÷', backgroundColor: operatorButtonColor, textColor: operatorTextColor, onPressed: () => _buttonPressed('÷')),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          CalculatorButton(text:'7', backgroundColor: numberButtonColor, textColor: numberTextColor, onPressed: () => _buttonPressed('7')),
                          CalculatorButton(text:'8', backgroundColor: numberButtonColor, textColor: numberTextColor, onPressed: () => _buttonPressed('8')),
                          CalculatorButton(text:'9', backgroundColor: numberButtonColor, textColor: numberTextColor, onPressed: () => _buttonPressed('9')),
                          CalculatorButton(text:'×', backgroundColor: operatorButtonColor, textColor: operatorTextColor, onPressed: () => _buttonPressed('×')),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          CalculatorButton(text:'4', backgroundColor: numberButtonColor, textColor: numberTextColor, onPressed: () => _buttonPressed('4')),
                          CalculatorButton(text:'5', backgroundColor: numberButtonColor, textColor: numberTextColor, onPressed: () => _buttonPressed('5')),
                          CalculatorButton(text:'6', backgroundColor: numberButtonColor, textColor: numberTextColor, onPressed: () => _buttonPressed('6')),
                          CalculatorButton(text:'-', backgroundColor: operatorButtonColor, textColor: operatorTextColor, onPressed: () => _buttonPressed('-')),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          CalculatorButton(text:'1', backgroundColor: numberButtonColor, textColor: numberTextColor, onPressed: () => _buttonPressed('1')),
                          CalculatorButton(text:'2', backgroundColor: numberButtonColor, textColor: numberTextColor, onPressed: () => _buttonPressed('2')),
                          CalculatorButton(text:'3', backgroundColor: numberButtonColor, textColor: numberTextColor, onPressed: () => _buttonPressed('3')),
                          CalculatorButton(text:'+', backgroundColor: operatorButtonColor, textColor: operatorTextColor, onPressed: () => _buttonPressed('+')),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                           CalculatorButton(text:'⌫', backgroundColor: numberButtonColor, textColor: numberTextColor, onPressed: () => _buttonPressed('⌫')),
                           CalculatorButton(text:'0', flex: 2, backgroundColor: numberButtonColor, textColor: numberTextColor, onPressed: () => _buttonPressed('0')),
                           CalculatorButton(text:'.', backgroundColor: numberButtonColor, textColor: numberTextColor, onPressed: () => _buttonPressed('.')),
                           CalculatorButton(text:'=', backgroundColor: operatorButtonColor, textColor: operatorTextColor, onPressed: () => _buttonPressed('=')),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
