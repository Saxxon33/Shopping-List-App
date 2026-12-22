// ignore_for_file: constant_identifier_names, non_constant_identifier_names

import 'package:flutter/material.dart';

class NewTextStyle {
  static const TextStyle Form_Label = TextStyle(
    fontSize: 18.0,
    fontWeight: FontWeight.bold,
  );
  
  static const TextStyle Form_Error = TextStyle(
    fontSize: 14.0,
    fontWeight: FontWeight.bold,
    color: Colors.red,
  );

  static final TextStyle Screen_Title = TextStyle(
    fontSize: 30.0,
    fontWeight: FontWeight.bold,
    color: Colors.blue[900],
  );

  static final TextStyle Submit_Button = TextStyle(
    fontSize: 20.0,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  ); 

}