import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import '../models/piece_model.dart';

class GameProvider extends ChangeNotifier {
  final Random _random = Random();
  
  // ESTADOS DO JOGO
  late Piece currentPiece;
  Timer? _timer;
  bool isStarting = true;
  bool isGameOver = false; 
  int startCount = 3;
  int score = 0;
  int speed = 500; 

  // Tabuleiro (Matriz 10x6)
  List<List<int>> board = List.generate(10, (_) => List.generate(6, (_) => 0));

  // Lista com as formas de peças
  final List<Piece Function()> _pieces = [
    PieceShape.lShape,
    PieceShape.lineShape,
    PieceShape.tShape,
    PieceShape.zShape,
  ];

  // CONTROLE DO FLUXO DO JOGO

  void startGameCountdown() {
    startCount = 3;
    isStarting = true;
    isGameOver = false; 
    score = 0;
    board = List.generate(10, (_) => List.generate(6, (_) => 0)); // Reseta o tabuleiro
    currentPiece = _getRandomPiece();
    notifyListeners();

    Timer.periodic(const Duration(seconds: 1), (timer) {
      startCount--;

      if (startCount <= 0) {
        timer.cancel();
        isStarting = false;
        _startLoop();
      }
      notifyListeners(); // Substitui o antigo onUpdate()
    });
  }

  void _startLoop() {
    _timer?.cancel();
    _timer = Timer.periodic(Duration(milliseconds: speed), (_) {
      if (_canMoveDown()) {
        currentPiece.row++;
      } else {
        _handlePieceLock();
      }
      notifyListeners();
    });
  }

  void stop() {
    isGameOver = true; 
    _timer?.cancel();
    notifyListeners();
  }

  // Mudança de velocidade unificada e limpa
  void updateSpeed(int newSpeed) {
    if (isStarting || isGameOver || speed == newSpeed) return;
    speed = newSpeed;
    if (_timer?.isActive ?? false) {
      _startLoop(); // Reinicia o loop com a nova velocidade
    }
  }

  // LOGICA INTERNA (Privada, bem dividida)

  Piece _getRandomPiece() => _pieces[_random.nextInt(_pieces.length)]();

  void _handlePieceLock() {
    // 1. Fixa a peça atual no tabuleiro
    for (int r = 0; r < currentPiece.shape.length; r++) {
      for (int c = 0; c < currentPiece.shape[r].length; c++) {
        if (currentPiece.shape[r][c] == 1) {
          board[currentPiece.row + r][currentPiece.col + c] = currentPiece.id;
        }
      }
    }
    score++;

    // 2. Cria a nova peça
    Piece nextPiece = _getRandomPiece();

    // 3. AGORA SIM testamos se o spawn dela está bloqueado no topo (row=0, col=padrão) antes de substituir
    if (_checkSpawnBlocked(nextPiece)) {
      stop();
    } else {
      currentPiece = nextPiece;
    }
  }

  bool _checkSpawnBlocked(Piece piece) {
    for (int r = 0; r < piece.shape.length; r++) {
      for (int c = 0; c < piece.shape[r].length; c++) {
        if (piece.shape[r][c] == 1) {
          // Checa diretamente no ponto de spawn inicial da peça nova
          if (board[piece.row + r][piece.col + c] > 0) {
            return true;
          }
        }
      }
    }
    return false;
  }

  // VALIDAÇÕES E MOVIMENTOS (Públicos para a UI disparar nos botões)

  bool _canMoveDown() {
    for (int r = 0; r < currentPiece.shape.length; r++) {
      for (int c = 0; c < currentPiece.shape[r].length; c++) {
        if (currentPiece.shape[r][c] == 1) {
          int nextRow = currentPiece.row + r + 1;
          int nextCol = currentPiece.col + c;

          if (nextRow >= 10 || nextCol < 0 || nextCol >= 6) return false;
          if (board[nextRow][nextCol] > 0) return false; 
        }
      }
    }
    return true;
  }

  void movLeft() {
    if (isStarting || isGameOver) return; 
    if (_canMoveSide(-1)) {
      currentPiece.col--;
      notifyListeners();
    }
  }

  void movRight() {
    if (isStarting || isGameOver) return; 
    if (_canMoveSide(1)) {
      currentPiece.col++;
      notifyListeners();
    }
  }

  bool _canMoveSide(int direction) {
    for (int r = 0; r < currentPiece.shape.length; r++) {
      for (int c = 0; c < currentPiece.shape[r].length; c++) {
        if (currentPiece.shape[r][c] == 1) {
          int nextRow = currentPiece.row + r;
          int nextCol = currentPiece.col + c + direction;
          
          if (nextCol < 0 || nextCol >= 6) return false;
          if (board[nextRow][nextCol] > 0) return false;
        }
      }
    }
    return true;
  }

  void rotatePiece() {
    if (isStarting || isGameOver) return;
    
    List<List<int>> rotated = _rotateMatrix(currentPiece.shape);
    
    // Evita que a rotação jogue a peça para fora do tabuleiro ou sobre outra peça
    if (_canRotate(rotated)) {
      currentPiece.shape = rotated;
      notifyListeners();
    }
  }

  bool _canRotate(List<List<int>> newShape) {
    for (int r = 0; r < newShape.length; r++) {
      for (int c = 0; c < newShape[r].length; c++) {
        if (newShape[r][c] == 1) {
          int boardRow = currentPiece.row + r;
          int boardCol = currentPiece.col + c;

          if (boardRow >= 10 || boardCol < 0 || boardCol >= 6) return false;
          if (board[boardRow][boardCol] > 0) return false;
        }
      }
    }
    return true;
  }

  List<List<int>> _rotateMatrix(List<List<int>> matrix) {
    int rows = matrix.length;
    int cols = matrix[0].length;
    List<List<int>> rotated = List.generate(cols, (_) => List.filled(rows, 0));

    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        rotated[c][rows - 1 - r] = matrix[r][c];
      }
    }
    return rotated;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}