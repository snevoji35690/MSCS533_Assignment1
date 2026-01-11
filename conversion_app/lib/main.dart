import 'package:flutter/material.dart';
import 'converters.dart';

/// Entry point of the Flutter application.
void main() {
  runApp(const ConversionApp());
}

/// Root widget of the application.
class ConversionApp extends StatelessWidget {
  const ConversionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Metric & Imperial Converter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const ConversionPage(),
    );
  }
}

/// Enum representing the supported conversion types.
enum ConversionType {
  milesToKilometers,
  kilometersToMiles,
  poundsToKilograms,
  kilogramsToPounds,
}

/// Main screen that displays the conversion UI.
class ConversionPage extends StatefulWidget {
  const ConversionPage({super.key});

  @override
  State<ConversionPage> createState() => _ConversionPageState();
}

class _ConversionPageState extends State<ConversionPage> {
  final TextEditingController _inputController = TextEditingController();

  ConversionType _selectedConversion = ConversionType.milesToKilometers;
  String _resultText = '';
  String _selectedSystem = 'Imperial to Metric'; // Just a label for the user.

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  String _conversionLabel(ConversionType type) {
    switch (type) {
      case ConversionType.milesToKilometers:
        return 'Miles → Kilometers';
      case ConversionType.kilometersToMiles:
        return 'Kilometers → Miles';
      case ConversionType.poundsToKilograms:
        return 'Pounds → Kilograms';
      case ConversionType.kilogramsToPounds:
        return 'Kilograms → Pounds';
    }
  }

  void _convert() {
    final String rawInput = _inputController.text.trim();

    if (rawInput.isEmpty) {
      _showError('Please enter a value to convert.');
      return;
    }

    final double? value = double.tryParse(rawInput);
    if (value == null) {
      _showError('Please enter a valid numeric value.');
      return;
    }

    double result;

    switch (_selectedConversion) {
      case ConversionType.milesToKilometers:
        result = milesToKilometers(value);
        break;
      case ConversionType.kilometersToMiles:
        result = kilometersToMiles(value);
        break;
      case ConversionType.poundsToKilograms:
        result = poundsToKilograms(value);
        break;
      case ConversionType.kilogramsToPounds:
        result = kilogramsToPounds(value);
        break;
    }

    setState(() {
      _resultText = result.toStringAsFixed(3);
    });
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TEST APP 123'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const Text(
              'Metric & Imperial Unit Converter',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            const Text(
              'Select measurement direction:',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _selectedSystem,
              items: const [
                DropdownMenuItem(
                  value: 'Imperial to Metric',
                  child: Text('Imperial → Metric'),
                ),
                DropdownMenuItem(
                  value: 'Metric to Imperial',
                  child: Text('Metric → Imperial'),
                ),
              ],
              onChanged: (String? newValue) {
                if (newValue == null) return;
                setState(() {
                  _selectedSystem = newValue;
                  if (_selectedSystem == 'Imperial to Metric') {
                    _selectedConversion = ConversionType.milesToKilometers;
                  } else {
                    _selectedConversion = ConversionType.kilometersToMiles;
                  }
                });
              },
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            const Text(
              'Select conversion type:',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),

            DropdownButtonFormField<ConversionType>(
              value: _selectedConversion,
              items: ConversionType.values.map((ConversionType type) {
                return DropdownMenuItem<ConversionType>(
                  value: type,
                  child: Text(_conversionLabel(type)),
                );
              }).toList(),
              onChanged: (ConversionType? newType) {
                if (newType == null) return;
                setState(() {
                  _selectedConversion = newType;
                });
              },
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            const Text(
              'Enter value to convert:',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),

            TextField(
              controller: _inputController,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                hintText: 'e.g., 10.5',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            SizedBox(
              height: 48,
              child: ElevatedButton(
                onPressed: _convert,
                child: const Text(
                  'Convert',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 24),

            const Text(
              'Result:',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
            ),
            const SizedBox(height: 8),

            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                _resultText.isEmpty ? 'No result yet.' : _resultText,
                style: const TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
