import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  final double mass;
  final double velocity;
  final double kineticEnergy;

  const ResultScreen({
    super.key,
    required this.mass,
    required this.velocity,
    required this.kineticEnergy,
  });

  // Функция для определения цвета результата на основе величины энергии
  Color _getEnergyColor() {
    if (kineticEnergy < 10) return Colors.green;
    if (kineticEnergy < 100) return Colors.blue;
    if (kineticEnergy < 1000) return Colors.orange;
    return Colors.red;
  }

  // Функция для получения описания энергии
  String _getEnergyDescription() {
    if (kineticEnergy < 1) return 'Практически нулевая энергия';
    if (kineticEnergy < 10) return 'Очень маленькая энергия';
    if (kineticEnergy < 100) return 'Небольшая энергия';
    if (kineticEnergy < 1000) return 'Средняя энергия';
    if (kineticEnergy < 10000) return 'Большая энергия';
    if (kineticEnergy < 100000) return 'Очень большая энергия';
    return 'Колоссальная энергия! Будьте осторожны!';
  }

  // Функция для получения иконки в зависимости от величины энергии
  IconData _getEnergyIcon() {
    if (kineticEnergy < 10) return Icons.battery_1_bar;
    if (kineticEnergy < 100) return Icons.battery_3_bar;
    if (kineticEnergy < 1000) return Icons.battery_5_bar;
    if (kineticEnergy < 10000) return Icons.battery_6_bar;
    return Icons.battery_full;
  }

  @override
  Widget build(BuildContext context) {
    final energyColor = _getEnergyColor();
    final energyDescription = _getEnergyDescription();
    final energyIcon = _getEnergyIcon();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Результат расчета'),
        backgroundColor: Colors.blue[800],
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Заголовок
            const Text(
              'Результаты расчета кинетической энергии:',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),

            const SizedBox(height: 10),

            const Divider(thickness: 2),

            const SizedBox(height: 20),

            // Карточка с входными данными
            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Входные данные:',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),

                    const SizedBox(height: 15),

                    // Масса
                    Row(
                      children: [
                        Icon(Icons.scale, color: Colors.blue[700], size: 28),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Масса тела:',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey,
                                ),
                              ),
                              Text(
                                '${mass.toStringAsFixed(2)} кг',
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    const Divider(height: 1),

                    const SizedBox(height: 15),

                    // Скорость
                    Row(
                      children: [
                        Icon(Icons.speed, color: Colors.blue[700], size: 28),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Скорость:',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey,
                                ),
                              ),
                              Text(
                                '${velocity.toStringAsFixed(2)} м/с',
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            // Карточка с результатом
            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              color: energyColor.withOpacity(0.1),
              child: Padding(
                padding: const EdgeInsets.all(25.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(energyIcon, color: energyColor, size: 32),
                        const SizedBox(width: 10),
                        const Text(
                          'Кинетическая энергия:',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    // Основной результат
                    Text(
                      '${kineticEnergy.toStringAsFixed(2)} Дж',
                      style: TextStyle(
                        fontSize: 42,
                        fontWeight: FontWeight.bold,
                        color: energyColor,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 10),

                    // Описание энергии
                    Text(
                      energyDescription,
                      style: TextStyle(
                        fontSize: 18,
                        color: energyColor,
                        fontStyle: FontStyle.italic,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 15),

                    // Дополнительная информация
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: energyColor.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: energyColor.withOpacity(0.3),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            children: [
                              Text(
                                '${(kineticEnergy / 4184).toStringAsFixed(4)}',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: energyColor,
                                ),
                              ),
                              const Text(
                                'ккал',
                                style: TextStyle(fontSize: 14),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              Text(
                                '${(kineticEnergy / 3600000).toStringAsFixed(6)}',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: energyColor,
                                ),
                              ),
                              const Text(
                                'кВт·ч',
                                style: TextStyle(fontSize: 14),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              Text(
                                '${(kineticEnergy / 1000).toStringAsFixed(3)}',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: energyColor,
                                ),
                              ),
                              const Text('кДж', style: TextStyle(fontSize: 14)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            // Детали расчета
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Детали расчета:',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),

                    const SizedBox(height: 15),

                    // Формула
                    Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: Colors.blue[50],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const Text(
                            'Используемая формула:',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'E = (m × v²) / 2',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue[800],
                            ),
                          ),
                          const SizedBox(height: 5),
                          const Text(
                            'где: E - кинетическая энергия, m - масса, v - скорость',
                            style: TextStyle(fontSize: 14),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Пошаговый расчет
                    const Text(
                      'Пошаговый расчет:',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Padding(
                      padding: const EdgeInsets.only(left: 10.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '1. v² = ${velocity.toStringAsFixed(2)}² = ${(velocity * velocity).toStringAsFixed(4)}',
                            style: const TextStyle(fontSize: 16),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            '2. m × v² = ${mass.toStringAsFixed(2)} × ${(velocity * velocity).toStringAsFixed(4)} = ${(mass * velocity * velocity).toStringAsFixed(4)}',
                            style: const TextStyle(fontSize: 16),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            '3. E = (m × v²) / 2 = ${(mass * velocity * velocity).toStringAsFixed(4)} / 2 = ${kineticEnergy.toStringAsFixed(2)} Дж',
                            style: const TextStyle(fontSize: 16),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 15),

                    // Физический смысл
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.green[50],
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(width: 1),
                      ),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Физический смысл:',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'Кинетическая энергия — это энергия движущегося тела. '
                            'Чем больше масса тела и чем выше его скорость, '
                            'тем больше кинетическая энергия.',
                            style: TextStyle(fontSize: 15),
                            textAlign: TextAlign.justify,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            // Кнопка возврата
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.arrow_back, size: 24),
                label: const Text(
                  'Вернуться к расчету',
                  style: TextStyle(fontSize: 18),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue[700],
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 15,
                  ),
                  elevation: 5,
                ),
              ),
            ),

            const SizedBox(height: 10),

            // Информация о приложении
            Container(
              margin: const EdgeInsets.only(top: 20),
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.info_outline, color: Colors.blue[700], size: 20),
                  const SizedBox(width: 10),
                  const Text(
                    'Лабораторная работа №3. Взаимодействие с пользователем и навигация',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
