import 'package:flutter/material.dart';
import 'package:shopping/models/get_color.dart';
import 'package:shopping/Styles/text_styles.dart';

class Item_Cont extends StatelessWidget {
  const Item_Cont({super.key, required this.item, required this.list_color});

  final Map item;
  final String list_color;

  @override
  Widget build(BuildContext context) {
    return  Column(
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 15),
          color: get_Color(list_color),
          child: Row(
            children: [
              Expanded(
                flex: 4,
                child: Text(item['name'], style: NewTextStyle.Submit_Button)
                ),
              Expanded(
                flex: 1,
                child: Text(item['quantity'], style: NewTextStyle.Submit_Button)
              ),
              Expanded(
                flex: 1,
                child: item["urgent"] == "1"? Icon(Icons.warning, color: Colors.white): Text("")
                    
              ),
            ],
          ),
        ),
        SizedBox(height: 30),
      ],
    );
  }
}