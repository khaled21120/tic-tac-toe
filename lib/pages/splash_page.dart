import 'package:avatar_glow/avatar_glow.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/xo_provider.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    final xoProvider = context.watch<XoProvider>();

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Title
              Text(
                'Tic Tac Toe',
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

              // Avatar Glow
              AvatarGlow(
                duration: const Duration(seconds: 2),
                glowColor: Colors.blueAccent,
                repeat: true,
                startDelay: const Duration(seconds: 1),
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      style: BorderStyle.none,
                    ),
                  ),
                  child: CircleAvatar(
                    backgroundColor: Colors.grey[900],
                    radius: 100,
                    child: Image.asset(
                      fit: BoxFit.scaleDown,
                      'assets/images/game.png',
                      color: Colors.blueAccent,
                    ),
                  ),
                ),
              ),

              // Created by Khaled
              Text(
                '@Created by Khaled',
                style: TextStyle(
                    fontFamily: 'Orbitron',
                    fontSize: 28,
                    color: Colors.white,
                    shadows: [
                      Shadow(
                        blurRadius: 8,
                        color: Colors.blueAccent,
                      ),
                    ]),
              ),

              // Start Game Button
              ElevatedButton(
                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.all(Colors.blueGrey),
                    padding: WidgetStateProperty.all(
                      const EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 20,
                      ),
                    ),
                    fixedSize: WidgetStateProperty.all(
                      Size(250, 50),
                    ),
                    shape: WidgetStateProperty.all(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pushNamed(context, '/home');
                    xoProvider.resetGame();
                    xoProvider.resetScore();
                  },
                  child: Text(
                    'Start Game',
                    style: TextStyle(
                        fontFamily: 'Orbitron',
                        fontSize: 15,
                        color: Colors.white,
                        shadows: [
                          Shadow(
                            blurRadius: 8,
                            color: Colors.blueAccent,
                          ),
                        ]),
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
