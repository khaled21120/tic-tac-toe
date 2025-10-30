// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/xo_provider.dart';

class GridViewer extends StatelessWidget {
  const GridViewer({super.key});

  @override
  Widget build(BuildContext context) {
    final xoProvider = context.watch<XoProvider>();
    return GridView.count(
      crossAxisCount: 3,
      children: List.generate(
        9,
        (index) => GestureDetector(
          onTap: () => xoProvider.changeDisplayText(index, context: context),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.indigo, width: 4),
              boxShadow: xoProvider.displayText[index].isNotEmpty
                  ? [
                      BoxShadow(
                        color: xoProvider.displayText[index] == 'X'
                            ? Colors.blueAccent.withOpacity(0.6)
                            : Colors.pinkAccent.withOpacity(0.6),
                        blurRadius: 12,
                        spreadRadius: 2,
                      ),
                    ]
                  : [],
            ),

            // Display X or O
            child: Center(
              child: AnimatedOpacity(
                opacity: xoProvider.displayText[index].isNotEmpty ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 300),
                child: Text(
                  xoProvider.displayText[index],
                  style: TextStyle(
                    fontSize: 50,
                    fontWeight: FontWeight.bold,
                    color: xoProvider.displayText[index] == 'X'
                        ? Colors.blueAccent
                        : Colors.pinkAccent,
                    shadows: [
                      Shadow(
                        blurRadius: 10,
                        color: xoProvider.displayText[index] == 'X'
                            ? Colors.blueAccent
                            : Colors.pinkAccent,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
