import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: MyConverter(),
    
  ));
}

class MyConverter extends StatefulWidget {
  const MyConverter({super.key});

  @override
  State<MyConverter> createState() => MyConverterState();
}

class MyConverterState extends State<MyConverter> {
  
  String type = 'Temperature';
  String fromunit = 'Celsius';
  String tounit = 'Fahrenheit';
  double inputNumber = 0.0;
  String resultText = 'Result will appear here';
  List<String> types = ['Temperature', 'Length', 'Weight', 'USD to LBP'];
  Map<String, List<String>> unitOptions = {
    'Temperature': ['Celsius', 'Fahrenheit', 'Kelvin'],
    'Length': ['Meters', 'Kilometers', 'Miles', 'Feet'],
    'Weight': ['Kilograms', 'Grams', 'Pounds'],
    'USD to LBP': ['USD', 'LBP'],
  };

  
  void calculate() {
    double result = 0.0;

    if (type == 'Temperature') {
      if (fromunit == 'Celsius' && tounit == 'Fahrenheit') {
        result = (inputNumber * 9 / 5) + 32;
      } else if (fromunit == 'Fahrenheit' && tounit == 'Celsius') {
        result = (inputNumber - 32) * 5 / 9;
      } else if (fromunit == 'Celsius' && tounit == 'Kelvin') {
        result = inputNumber + 273.15;
      } else if (fromunit == 'Kelvin' && tounit == 'Celsius') {
        result = inputNumber - 273.15;
      } else {
        result = inputNumber;
      }
    } else if (type == 'Length') {
      
      double meters = 0.0;
      if (fromunit == 'Meters') { meters = inputNumber; } 
      else if (fromunit == 'Kilometers') {meters = inputNumber * 1000;}
      else if (fromunit == 'Miles') {meters = inputNumber * 1609.34;}
      else if (fromunit == 'Feet') {meters = inputNumber * 0.3048;}

      if (tounit == 'Meters') { result = meters;} 
      else if (tounit == 'Kilometers') {result = meters / 1000;}
      else if (tounit == 'Miles') {result = meters / 1609.34;}
      else if (tounit == 'Feet') {result = meters / 0.3048;}
    } else if (type == 'Weight') {
      double kg = 0.0;
      if (fromunit == 'Kilograms') {
        kg = inputNumber;
      } else if (fromunit == 'Grams') {kg = inputNumber / 1000;}
      else if (fromunit == 'Pounds') {kg = inputNumber * 0.453592;}

      if (tounit == 'Kilograms') {
        result = kg;
      } else if (tounit == 'Grams') {result = kg * 1000;}
      else if (tounit == 'Pounds') {result = kg / 0.453592;}
    } else if (type == 'USD to LBP') {
      
      if (fromunit == 'USD' && tounit == 'LBP') {
        result = inputNumber * 89500;
      } else if (fromunit == 'LBP' && tounit == 'USD') {
        result = inputNumber / 89500;
      } else {
        result = inputNumber;
      }
    }

    
    setState(() {
      resultText = result.toStringAsFixed(2);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('your choice Converter'),
        backgroundColor: const Color.fromARGB(255, 100, 143, 178),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text('1. Choose Category:'),
            DropdownButton<String>(
              value: type,
              items: types.map((String value) {
                return DropdownMenuItem(value: value, child: Text(value));
              }).toList(),
              onChanged: (newValue) {
                setState(() {
                  type = newValue!;
                  fromunit = unitOptions[type]![0];
                  tounit = unitOptions[type]![1];
                });
                calculate();
              },
            ),
            const SizedBox(height: 20),

            
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    const Text('From:'),
                    DropdownButton<String>(
                      value: fromunit,  
                      items: unitOptions[type]!.map((String value) {
                        return DropdownMenuItem(value: value, child: Text(value));
                      }).toList(),
                      onChanged: (newValue) {
                        setState(() {
                          fromunit = newValue!;
                        });
                        calculate();
                      },
                    ),
                  ],
                ),
                const Icon(Icons.arrow_forward),
                Column(
                  children: [
                    const Text('To:'),
                    DropdownButton<String>(
                      value: tounit,
                      items: unitOptions[type]!.map((String value) {
                        return DropdownMenuItem(value: value, child: Text(value));
                      }).toList(),
                      onChanged: (newValue) {
                        setState(() {
                          tounit = newValue!;
                        });
                        calculate();
                      },
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),

            
            const Text('2. Enter Number:'),
            TextField(
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                inputNumber = double.tryParse(value) ?? 0.0;
                calculate();
              },
            ),
            const SizedBox(height: 40),

            
            const Text(
              'Result:',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              '$resultText $tounit',
              style: const TextStyle(fontSize: 30, color: Colors.blue),
            ),
          ],
        ),
      ),
    );
  }
}
