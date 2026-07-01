import 'dart:async';
import 'package:brain_tetris/components/btn_shape.dart';
import 'package:brain_tetris/components/game_grid.dart';
import 'package:brain_tetris/components/header.dart';
import 'package:brain_tetris/controllers/game_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Certifique-se de importar o pacote Provider

class GameScreen extends StatefulWidget {
  final String playerName;

  const GameScreen({super.key, required this.playerName});


  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  StreamSubscription? accelerometerSub;
  bool canTiltMove = true;
  bool gameFinished = false;

  @override
  void initState() {
    super.initState();
    // Executa após a renderização do primeiro frame para inicializar o jogo com segurança
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<GameProvider>(context, listen: false);
      provider.startGameCountdown();

      // Monitora o fim de jogo vindo do Provider
      provider.addListener(_onProviderUpdate);
    });
  }

  void _onProviderUpdate() {
    final provider = Provider.of<GameProvider>(context, listen: false);
    if (provider.isGameOver && !gameFinished) {
      finishGame(provider.score);
    }
  }

  @override
  void dispose() {
    final provider = Provider.of<GameProvider>(context, listen: false);
    provider.removeListener(_onProviderUpdate);
    accelerometerSub?.cancel();
    super.dispose();
  }

  // Função encerra o jogo e exibe o feedback visual
  Future<void> finishGame(int score) async {
    if (gameFinished) return;
    gameFinished = true;

    final provider = Provider.of<GameProvider>(context, listen: false);
    provider.stop();

    if (!mounted) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) {
        return AlertDialog(
          title: const Text('Partida Encerrada'),
          content: Text('Pontuação final: $score'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Fecha o dialog
                Navigator.pop(context); // Volta para a HomeScreen
              },
              child: const Text('OK', style: TextStyle(color: Colors.black)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final gameProvider = context.watch<GameProvider>();

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Header(), // Painel de Pontuação
              // Tabuleiro Responsivo ou Tela de Contagem Regressiva
              Expanded(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                    child: AspectRatio(
                      aspectRatio: 6 / 10,
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.white24, width: 2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: gameProvider.isStarting
                            ? Center(
                                child: Text(
                                  '${gameProvider.startCount}',
                                  style: const TextStyle(
                                    fontSize: 48,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              )
                            : GameGrid(
                                currentPiece: gameProvider.currentPiece,
                                board: gameProvider.board,
                              ),
                      ),
                    ),
                  ),
                ),
              ),

              // Botão Encerrar
              Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: BtnShape(
                  text: 'ENCERRAR',
                  onPressed: () => finishGame(gameProvider.score),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
