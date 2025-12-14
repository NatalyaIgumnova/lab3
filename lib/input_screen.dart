import 'package:flutter/material.dart';
import 'package:lab3/result_screen.dart';

class InputScreen extends StatefulWidget {
  const InputScreen({super.key});

  @override
  _InputScreenState createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _massController = TextEditingController();
  final TextEditingController _velocityController = TextEditingController();
  bool _isAgreed = false;
  String? _massError;
  String? _velocityError;

  @override
  void dispose() {
    _massController.dispose();
    _velocityController.dispose();
    super.dispose();
  }

  String? _validateMass(String? value) {
    if (value == null || value.isEmpty) {
      return 'Пожалуйста, введите массу';
    }

    final mass = double.tryParse(value);
    if (mass == null) {
      return 'Пожалуйста, введите корректное число';
    }

    if (mass <= 0) {
      return 'Масса должна быть больше 0';
    }

    if (mass > 1000000) {
      return 'Масса слишком большая';
    }

    return null;
  }

  String? _validateVelocity(String? value) {
    if (value == null || value.isEmpty) {
      return 'Пожалуйста, введите скорость';
    }

    final velocity = double.tryParse(value);
    if (velocity == null) {
      return 'Пожалуйста, введите корректное число';
    }

    if (velocity < 0) {
      return 'Скорость не может быть отрицательной';
    }

    if (velocity > 300000) {
      return 'Скорость слишком большая';
    }

    return null;
  }

  double _calculateKineticEnergy(double mass, double velocity) {
    return (mass * velocity * velocity) / 2;
  }

  void _calculateAndNavigate() {
    setState(() {
      _massError = _validateMass(_massController.text);
      _velocityError = _validateVelocity(_velocityController.text);
    });

    if (!_isAgreed) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Пожалуйста, согласитесь на обработку данных'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (_massError == null && _velocityError == null) {
      final mass = double.parse(_massController.text);
      final velocity = double.parse(_velocityController.text);
      final energy = _calculateKineticEnergy(mass, velocity);

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ResultScreen(
            mass: mass,
            velocity: velocity,
            kineticEnergy: energy,
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Пожалуйста, исправьте ошибки в форме'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Калькулятор кинетической энергии'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Center(
              child: Text(
                'Игумнова Наталья Романовна',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: _massController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Масса тела (кг)',
                  hintText: 'Введите массу в килограммах',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  errorText: _massError,
                  prefixIcon: const Icon(Icons.scale),
                ),
                onChanged: (value) {
                  setState(() {
                    _massError = _validateMass(value);
                  });
                },
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: _velocityController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Скорость (м/с)',
                  hintText: 'Введите скорость в метрах в секунду',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  errorText: _velocityError,
                  prefixIcon: const Icon(Icons.speed),
                ),
                onChanged: (value) {
                  setState(() {
                    _velocityError = _validateVelocity(value);
                  });
                },
              ),

              const SizedBox(height: 20),

              CheckboxListTile(
                title: const Text(
                  'Я согласен на обработку персональных данных',
                  style: TextStyle(fontSize: 16),
                ),
                subtitle: const Text(
                  'Необходимо для выполнения расчетов',
                  style: TextStyle(fontSize: 14),
                ),
                value: _isAgreed,
                onChanged: (bool? value) {
                  setState(() {
                    _isAgreed = value ?? false;
                  });
                },
                controlAffinity: ListTileControlAffinity.leading,
                activeColor: Colors.blue,
              ),

              const SizedBox(height: 30),

              Center(
                child: ElevatedButton.icon(
                  onPressed: _calculateAndNavigate,
                  icon: const Icon(Icons.calculate),
                  label: const Text(
                    'Рассчитать кинетическую энергию',
                    style: TextStyle(fontSize: 18),
                  ),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Формула кинетической энергии:',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'E = (m × v²) / 2',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.blue[700],
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text('где:', style: TextStyle(fontSize: 14)),
                      const Text('E - кинетическая энергия (Дж)'),
                      const Text('m - масса тела (кг)'),
                      const Text('v - скорость тела (м/с)'),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
