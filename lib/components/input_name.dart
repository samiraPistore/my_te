import 'package:flutter/material.dart';

class InputName extends StatelessWidget {
  final TextEditingController controller;
  final GlobalKey<FormState> formKey;

  const InputName({
    super.key,
    required this.controller,
    required this.formKey,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          'INFORME SEU NOME',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        Form(
          key: formKey,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Container(
              color: Theme.of(context).colorScheme.surface,
              child: TextFormField(
                controller: controller,
                decoration: const InputDecoration(border: OutlineInputBorder()),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Por favor, insira seu nome';
                  }
                  return null;
                },
              ),
            ),
          ),
        ),
      ],
    );
  }
}