abstract class UnitConverter {
  double convert(double value, String from, String to);
  List<String> get units;
}

class TemperatureConverter implements UnitConverter {
  @override
  List<String> get units => ['Celsius', 'Fahrenheit', 'Kelvin'];

  @override
  double convert(double value, String from, String to) {
    if (from == to) return value;
    double celsius;
    if (from == 'Celsius') {
      celsius = value;
    } else if (from == 'Fahrenheit') {
      celsius = (value - 32) * 5 / 9;
    } else {
      celsius = value - 273.15;
    }

    if (to == 'Celsius') return celsius;
    if (to == 'Fahrenheit') return (celsius * 9 / 5) + 32;
    return celsius + 273.15;
  }
}

class LengthConverter implements UnitConverter {
  final Map<String, double> _unitToMeter = {
    'Meters': 1.0,
    'Kilometers': 1000.0,
    'Miles': 1609.34,
    'Feet': 0.3048,
  };

  @override
  List<String> get units => _unitToMeter.keys.toList();

  @override
  double convert(double value, String from, String to) {
    return value * (_unitToMeter[from]! / _unitToMeter[to]!);
  }
}

class WeightConverter implements UnitConverter {
  final Map<String, double> _unitToKg = {
    'Kilograms': 1.0,
    'Grams': 0.001,
    'Pounds': 0.453592,
    'Ounces': 0.0283495,
  };

  @override
  List<String> get units => _unitToKg.keys.toList();

  @override
  double convert(double value, String from, String to) {
    return value * (_unitToKg[from]! / _unitToKg[to]!);
  }
}

class CurrencyConverter implements UnitConverter {
  static const double rate = 89500.0; // 1 USD = 89500 LBP

  @override
  List<String> get units => ['USD', 'LBP'];

  @override
  double convert(double value, String from, String to) {
    if (from == 'USD' && to == 'LBP') return value * rate;
    if (from == 'LBP' && to == 'USD') return value / rate;
    return value;
  }
}
