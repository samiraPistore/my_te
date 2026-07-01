import 'package:flutter/material.dart' show Color;

class Piece {
  int id;
  int colum;
  int row;
  Color color;
  List<List<int>> shape = [];

  Piece({
    required this.id,
    required this.colum,
    required this.row,
    required this.color,
    required this.shape,
  });
}

class PieceShape{
  static Piece zShape(){
    return Piece(
      id: 1,
      colum: 0,
      row: 0,
      color: Color.fromARGB(255, 47, 186, 47),
      shape: [
        [1, 1, 0],
        [0, 1, 1],
      ],
    );
  }
  static Piece tShape(){
    return Piece(
      id: 2,
      colum: 0,
      row: 0,
      color: Color.fromARGB(255, 186, 47, 128),
     shape: [ 
      [0,1,0],
      [1,1,1]
     ],
    );
  }
  static Piece lShape(){
    return Piece(
      id: 3,
      colum: 0,
      row: 0,
      color: Color.fromARGB(255, 47, 47, 186),
     shape: [ 
      [1,0,0],
      [1,1,1]
     ],
    );
  }
  static Piece lineShape(){
    return Piece(
      id: 4,
      colum: 0,
      row: 0,
      color: Color.fromARGB(255, 186, 70, 47),
     shape: [ 
      [1,1,1,1]
     ],
    );
  }
}
