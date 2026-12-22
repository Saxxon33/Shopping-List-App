import 'package:flutter/material.dart';
import 'package:shopping/models/get_color.dart';

class Store_Title extends StatelessWidget {
  const Store_Title({super.key, required this.shop});
  
  final Map shop;

  @override
  Widget build(BuildContext context) {
    return Text(
      shop['store'],
      style: TextStyle(
        fontSize: 20.0,
        fontWeight: FontWeight.bold,
        color: get_Color(shop['color']),
      )
    );

  }
}