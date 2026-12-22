  import 'package:flutter/material.dart';

  get_Color(String hexColor) {
    String color1 = "0xFF"+ hexColor;
    int color2 = int.parse(color1);
    Color new_color = Color(color2);
    return new_color;
  }