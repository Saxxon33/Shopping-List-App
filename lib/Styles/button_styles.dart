// ignore_for_file: non_constant_identifier_names

import 'package:flutter/material.dart';

class NewButtonStyle {
  static final Submit_Button = TextButton.styleFrom(
    backgroundColor: Colors.blue[900],
    foregroundColor: Colors.white,
    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
    shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.all(Radius.circular(15)),
        //side: BorderSide(color: Colors.black, width: 1),
    ),
  );
}
