import 'package:brain_tetris/models/piece_model.dart';
import 'package:flutter/material.dart';

class GameGrid extends StatelessWidget {
  final Piece currentPiece;
  final List<List<int>> board;

  const GameGrid({
    super.key,
    required this.currentPiece,
    required this.board,
  });

@override
  Widget build(BuildContext context) {
    // Mapa auxiliar para descobrir a cor dos blocos fixos usando o ID
    Color getPieceColorById(int id) {
      switch (id) {
        case 1: return Colors.green;       // zShape
        case 2: return Colors.deepOrange;  // line
        case 3: return Colors.blue;        // lShape
        case 4: return Colors.pink;        // tShape
        default: return const Color(0xFFEDEDED); // Vazio
      }
    }

    return AspectRatio(
      aspectRatio: 6 / 10,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 60,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 6,
          ),
          itemBuilder: (context, index) {
            final row = index ~/ 6;
            final col = index % 6;

            // Pega o valor armazenado no tabuleiro (0 se vazio, ou o ID da peça)
            final boardValue = board[row][col];
            final isFixed = boardValue > 0;

            // bloco da peça atual
            bool isPiece = false;

            for (int r = 0; r < currentPiece.shape.length; r++) {
              for (int c = 0; c < currentPiece.shape[r].length; c++) {
                if (currentPiece.shape[r][c] == 1) {
                  if (row == currentPiece.row + r &&
                      col == currentPiece.col + c) {
                    isPiece = true;
                  }
                }
              }
            }

            // Define a cor final do quadrado
            Color displayColor = const Color(0xFFEDEDED);
            if (isPiece) {
              displayColor = currentPiece.color; // Usa a cor original da peça caindo
            } else if (isFixed) {
              displayColor = getPieceColorById(boardValue); // Busca a cor pelo ID salvo
            }

            return Container(
              margin: const EdgeInsets.all(1),
              decoration: BoxDecoration(
                color: displayColor,
                border: Border.all(color: Colors.black),
                borderRadius: const BorderRadius.all(Radius.circular(4)),
              ),
            );
          },
        ),
      ),
    );
  }}