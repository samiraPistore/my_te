import 'package:brain_tetris/components/btn_shape.dart';
import 'package:brain_tetris/components/input_name.dart';
import 'package:brain_tetris/models/user_model.dart';
import 'package:brain_tetris/routes/app_routes.dart';
import 'package:brain_tetris/screens/game_screen.dart';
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

      // Navega diretamente para a tela criando a rota aqui,
      // sem precisar declarar nada no main.dart!
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => GameScreen(playerName: Player.name),
        ),
      );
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
              InputName(controller: _name, formKey: _formKey),
              SizedBox(height: 20),
              BtnShape(text: 'Iniciar', onPressed: _startGame),
              SizedBox(height: 20),
              BtnShape(
                text: 'Ranking',
                onPressed: () {
                  Navigator.pushNamed(context, '/ranking');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
