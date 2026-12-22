import 'package:flutter/material.dart';
import 'package:shopping/models/get_color.dart';

class List_Title extends StatelessWidget {
  const List_Title({super.key, required this.shop});

  final Map shop;

  @override
  Widget build(BuildContext context) {
    return Text(
      shop['name'],
      style: TextStyle(
        fontSize: 30.0,
        fontWeight: FontWeight.bold,
        color: get_Color(shop['color']),
      )
    );
  }
}