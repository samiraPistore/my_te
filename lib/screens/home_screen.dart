import 'package:brain_tetris/components/btn_shape.dart';
import 'package:brain_tetris/models/user_model.dart';
import 'package:brain_tetris/screens/game__screen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _name = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _startGame() {
    if (_formKey.currentState!.validate()) {
      Player.name = _name.text.trim();

      Navigator.push(context, MaterialPageRoute(builder: (_) => GameScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/fundo.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'INFORME SEU NOME',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              Form(
                key: _formKey,
                child: Padding(
                  padding: EdgeInsets.all(20.0),
                  child: Container(
                    color: Theme.of(context).colorScheme.surface,
                    child: TextFormField(
                      controller: _name,
                      decoration: InputDecoration(
                                    
                        border: OutlineInputBorder(),
                        
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Por favor, insira seu nome';
                        }
                        return null;
                      },
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              BtnShape(text: 'Iniciar', onPressed: _startGame),
              SizedBox(height: 20),
              BtnShape(text: 'Ranking', onPressed: () {}),
            ],
          ),
        ),
      ),
    );
  }
}
