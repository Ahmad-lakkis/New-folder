import 'package:flutter/material.dart';
import 'utils/converters.dart';
import 'widgets/conversion_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final Map<String, UnitConverter> _converters = {
    'Temperature': TemperatureConverter(),
    'Length': LengthConverter(),
    'Weight': WeightConverter(),
    'USD to LBP': CurrencyConverter(),
  };

  late String _currentCategory;
  late String _fromUnit;
  late String _toUnit;
  double _inputValue = 0.0;
  String _outputValue = '0.00';

  @override
  void initState() {
    super.initState();
    _currentCategory = _converters.keys.first;
    _resetUnits();
  }

  void _resetUnits() {
    final units = _converters[_currentCategory]!.units;
    _fromUnit = units[0];
    _toUnit = units.length > 1 ? units[1] : units[0];
    _calculate();
  }

  void _calculate() {
    final converter = _converters[_currentCategory]!;
    final result = converter.convert(_inputValue, _fromUnit, _toUnit);
    setState(() {
      _outputValue = result.toStringAsFixed(2);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: const Text('ConvertPro', style: TextStyle(fontWeight: FontWeight.w800)),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 8),
            _buildCategorySelector(),
            const SizedBox(height: 32),
            ConversionCard(
              label: 'From',
              value: _fromUnit,
              units: _converters[_currentCategory]!.units,
              isInput: true,
              onUnitChanged: (val) {
                if (val != null) {
                  setState(() => _fromUnit = val);
                  _calculate();
                }
              },
              onValueChanged: (val) {
                setState(() => _inputValue = double.tryParse(val) ?? 0.0);
                _calculate();
              },
            ),
            const SizedBox(height: 16),
            Center(
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.swap_vert_rounded, color: Colors.white, size: 28),
              ),
            ),
            const SizedBox(height: 16),
            ConversionCard(
              label: 'To',
              value: _toUnit,
              units: _converters[_currentCategory]!.units,
              onUnitChanged: (val) {
                if (val != null) {
                  setState(() => _toUnit = val);
                  _calculate();
                }
              },
            ),
            const SizedBox(height: 32),
            _buildResultSummary(),
          ],
        ),
      ),
    );
  }

  Widget _buildCategorySelector() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: _converters.keys.map((category) {
          final isSelected = _currentCategory == category;
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: FilterChip(
              label: Text(category),
              selected: isSelected,
              onSelected: (val) {
                if (val) {
                  setState(() {
                    _currentCategory = category;
                    _resetUnits();
                  });
                }
              },
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              showCheckmark: false,
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildResultSummary() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Theme.of(context).colorScheme.primary, Theme.of(context).colorScheme.tertiary],
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          const Text(
            'CONVERSION RESULT',
            style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold, letterSpacing: 1.5),
          ),
          const SizedBox(height: 12),
          Text(
            '$_outputValue $_toUnit',
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w900),
          ),
        ],
      ),
    );
  }
}
