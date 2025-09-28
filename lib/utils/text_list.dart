import 'package:flutter/material.dart';

class TextTile extends StatelessWidget {
  final String child;
   final bool isSelected;
  final VoidCallback onTap;

  TextTile({required this.child, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding:const EdgeInsets.only(left: 20.0),
        child: Text(
          child,
          style:  TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: isSelected ? Colors.orange : Colors.grey
        ),
        ),
      ),
    );
  }
}
