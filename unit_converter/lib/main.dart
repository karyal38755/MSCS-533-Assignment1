import 'package:flutter/material.dart';
import 'converter.dart';

void main() {
  runApp(const ConversionApp());
}

class ConversionApp extends StatelessWidget {
  const ConversionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Unit Converter',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ConversionHomePage(),
    );
  }
}

class ConversionHomePage extends StatefulWidget {
  const ConversionHomePage({super.key});

  @override
  State<ConversionHomePage> createState() => _ConversionHomePageState();
}

class _ConversionHomePageState extends State<ConversionHomePage> {
  final TextEditingController _inputController = TextEditingController();
  String _selectedConversion = 'Miles to Kilometers';
  String _result = '';

  final List<String> _conversionOptions = [
    'Miles to Kilometers',
    'Kilometers to Miles',
    'Kilograms to Pounds',
    'Pounds to Kilograms',
    'Meters to Feet',
    'Feet to Meters',
  ];

  void _performConversion() {
    final inputText = _inputController.text;
    if (inputText.isEmpty) {
      setState(() => _result = 'Please enter a value.');
      return;
    }

    final double? value = double.tryParse(inputText);
    if (value == null) {
      setState(() => _result = 'Invalid number entered.');
      return;
    }

    double converted;
    switch (_selectedConversion) {
      case 'Miles to Kilometers':
        converted = UnitConverter.milesToKilometers(value);
        _result = '$value miles = ${converted.toStringAsFixed(2)} km';
        break;
      case 'Kilometers to Miles':
        converted = UnitConverter.kilometersToMiles(value);
        _result = '$value km = ${converted.toStringAsFixed(2)} miles';
        break;
      case 'Kilograms to Pounds':
        converted = UnitConverter.kilogramsToPounds(value);
        _result = '$value kg = ${converted.toStringAsFixed(2)} lbs';
        break;
      case 'Pounds to Kilograms':
        converted = UnitConverter.poundsToKilograms(value);
        _result = '$value lbs = ${converted.toStringAsFixed(2)} kg';
        break;
      case 'Meters to Feet':
        converted = UnitConverter.metersToFeet(value);
        _result = '$value m = ${converted.toStringAsFixed(2)} ft';
        break;
      case 'Feet to Meters':
        converted = UnitConverter.feetToMeters(value);
        _result = '$value ft = ${converted.toStringAsFixed(2)} m';
        break;
      default:
        _result = 'Unknown conversion type.';
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Measures Converter')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _inputController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Enter value',
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            DropdownButton<String>(
              value: _selectedConversion,
              items: _conversionOptions
                  .map((opt) => DropdownMenuItem(
                value: opt,
                child: Text(opt),
              ))
                  .toList(),
              onChanged: (value) {
                setState(() => _selectedConversion = value!);
              },
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _performConversion,
              child: const Text('Convert'),
            ),
            const SizedBox(height: 16),
            Text(
              _result,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            )
          ],
        ),
      ),
    );
  }
}
