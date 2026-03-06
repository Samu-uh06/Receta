import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        body: Row(
          children: [
            //texto y info
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Título
                    const Text(
                      'Strawberry Pavlova',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF212121),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Descripción
                    const Text(
                      'Pavlova is a meringue-based dessert named after the Russian '
                      'ballerina Anna Pavlova. Pavlova features a crisp crust and soft, '
                      'light inside, topped with fruit and whipped cream.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF424242),
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 20),

                    //borde rojo 
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.red, width: 2),
                      ),
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          //Estrellas y Reviews
                          Row(
                            children: [
                              Row(
                                children: List.generate(
                                  5,
                                  (_) => const Icon(
                                    Icons.star,
                                    color: Colors.black,
                                    size: 18,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              const Text(
                                '170 Reviews',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF212121),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),

                          // PREP / COOK / FEEDS
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _InfoItem(
                                icon: Icons.calendar_today,
                                label: 'PREP:',
                                value: '25 min',
                              ),
                              _InfoItem(
                                icon: Icons.timer_outlined,
                                label: 'COOK:',
                                value: '1 hr',
                              ),
                              _InfoItem(
                                icon: Icons.restaurant,
                                label: 'FEEDS:',
                                value: '4-6',
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            //imagen
            Expanded(
              child: SizedBox(
                height: double.infinity,
                child: Image.asset('assets/2.jpg', fit: BoxFit.cover),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Widget reutilizable para PREP / COOK / FEEDS
class _InfoItem extends StatelessWidget {
  const _InfoItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.green, size: 24),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Color(0xFF212121),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(fontSize: 13, color: Color(0xFF424242)),
        ),
      ],
    );
  }
}
