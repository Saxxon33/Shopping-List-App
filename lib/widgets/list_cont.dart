import 'package:flutter/material.dart';
import 'package:shopping/Styles/text_styles.dart';
import 'package:shopping/models/get_color.dart';

class List_Cont extends StatelessWidget {
  const List_Cont({super.key, required this.shop});

  final Map shop;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
             Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 8, horizontal: 15),
                color: get_Color(shop['color']),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(shop["name"], style: NewTextStyle.Submit_Button),
                    Text("store: ${shop["store"]}", style: NewTextStyle.Submit_Button),
                  ]
                  
                ),
              )
            ),
          ]
        ),
        SizedBox(height: 20,),
      ],
    );
  }
}