import 'package:flutter/material.dart';
import '../widgets/calc_button.dart';
import '../utils/calculator_logic.dart';
import '../utils/notification_service.dart';

class CalculatorPage extends StatefulWidget {
  @override
  _CalculatorPageState createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final CalculatorLogic _calc = CalculatorLogic();

  void _onButtonPressed(String value) {
    setState(() {
      _calc.input(value);
    });
  }

  @override
  void initState() {
    super.initState();
    NotificationService.init();
  }

  Widget _buildButtonRow(List<String> texts, {List<Color?>? colors}) {
    return Row(
      children: List.generate(texts.length, (index) {
        return CalcButton(
          text: texts[index],
          color: colors != null ? colors[index] : null,
          onTap: () => _onButtonPressed(texts[index]),
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            // Display Area
            Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 24),
              child: Text(
                _calc.output,
                style: const TextStyle(fontSize: 48, color: Colors.white),
              ),
            ),

            // Calculator Buttons
            _buildButtonRow(["7", "8", "9", "÷"], colors: [null, null, null, Colors.orange]),
            _buildButtonRow(["4", "5", "6", "×"], colors: [null, null, null, Colors.orange]),
            _buildButtonRow(["1", "2", "3", "-"], colors: [null, null, null, Colors.orange]),
            _buildButtonRow(["0", ".", "C", "+"], colors: [null, null, Colors.red, Colors.orange]),
            _buildButtonRow(["="], colors: [Colors.green]),

            // New Save Button
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      padding: const EdgeInsets.symmetric(vertical: 20),
                    ),
                    onPressed: () {
                      NotificationService.showNotification(
                        'Calculator Saved Value',
                        _calc.output,
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Saved: ${_calc.output}")),
                      );
                    },
                    child: const Text(
                      "Save",
                      style: TextStyle(fontSize: 22, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
