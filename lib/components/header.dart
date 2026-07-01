import 'package:flutter/material.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    return Column(
      children: [
        SafeArea(
          child: Text(
            '3',
            style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
          ),
        ),

        // Painel de Pontuação
        Text(
          'PONTUAÇÃO',
          style: TextStyle(
            fontSize: 18,
            color: color.onSurface,
            letterSpacing: 2,
          ),
        ),

        const SizedBox(height: 4),

        Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
          decoration: BoxDecoration(
            color: color.primary,
            borderRadius: const BorderRadius.all(Radius.circular(12)),
          ),

          child: Text(
            '{} pts',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: color.surface,
            ),
          ),
        ),
      ],
    );
  }
}
