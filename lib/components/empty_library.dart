import 'package:flutter/material.dart';

class EmptyLibrary extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.book, size: 64, color: Colors.grey),

          SizedBox(height: 12),

          Text(
            "Your library is empty!",
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),

          SizedBox(height: 12),

          Text(
            "Add your books to your library.",
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
