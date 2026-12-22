import 'package:flutter/material.dart';
import 'package:shopping/screens/list_view.dart';
import 'package:shopping/Styles/text_styles.dart';
import 'package:shopping/models/get_color.dart';

class List_Link extends StatelessWidget {
  const List_Link({super.key, required this.shop});

  final Map shop;
 


  @override
  Widget build(BuildContext context) {
    return 
      Column(
        children: [
          InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => List_View(shop:shop)
                  ),
                );
              },
              child: Row(children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 15, horizontal: 8),
                    color: get_Color(shop['color']),
                    child: Text("${shop['name']}", style: NewTextStyle.Submit_Button),
                  )
                ),
              ])
            ),
          SizedBox(height: 30,),
        ]
      );
  }
}