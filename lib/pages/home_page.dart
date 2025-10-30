import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../Widgets/grid_view.dart';
import '../providers/xo_provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final xoProvider = context.watch<XoProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Tic-Tac-Toe',
          style: TextStyle(
            fontFamily: 'Orbitron',
            fontSize: 32,
            color: Colors.white,
            shadows: [
              Shadow(
                blurRadius: 8,
                color: Colors.blueAccent,
              ),
            ],
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Scores
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Player Names
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(
                        'X Score: ',
                        style: TextStyle(
                            fontFamily: 'Orbitron',
                            fontSize: 32,
                            color: Colors.white,
                            shadows: [
                              Shadow(
                                blurRadius: 8,
                                color: Colors.blueAccent,
                              ),
                            ]),
                      ),
                      Text(
                        'O Score: ',
                        style: TextStyle(
                            fontFamily: 'Orbitron',
                            fontSize: 32,
                            color: Colors.white,
                            shadows: [
                              Shadow(
                                blurRadius: 8,
                                color: Colors.pinkAccent,
                              ),
                            ]),
                      ),
                    ],
                  ),
                  
                  // Player Scores 
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(
                        '${xoProvider.player1Score}',
                        style: TextStyle(
                            fontFamily: 'Orbitron',
                            fontSize: 25,
                            color: Colors.white,
                            shadows: [
                              Shadow(
                                blurRadius: 8,
                                color: Colors.blueAccent,
                              ),
                            ]),
                      ),
                      Text(
                        '${xoProvider.player2Score}',
                        style: TextStyle(
                            fontFamily: 'Orbitron',
                            fontSize: 25,
                            color: Colors.white,
                            shadows: [
                              Shadow(
                                blurRadius: 8,
                                color: Colors.pinkAccent,
                              ),
                            ]),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
         
          // Grid View 
          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: GridViewer(),
            ),
          ),

          // Reset Button
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    onPressed: () {
                      xoProvider.resetGame();
                      xoProvider.resetScore();
                    },
                    icon: const Icon(Icons.restart_alt),
                    label: const Text('Reset'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
