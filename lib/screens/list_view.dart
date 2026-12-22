import 'package:flutter/material.dart';
import 'package:shopping/widgets/top_app.dart';
import 'package:shopping/Styles/text_styles.dart';
import 'package:shopping/widgets/item_cont.dart';
import 'package:shopping/widgets/list_title.dart';
import 'package:shopping/widgets/store_title.dart';

import 'package:http/http.dart' as http;
import 'dart:convert';

class List_View extends StatefulWidget {
 
  const List_View({super.key, required this.shop});

  final Map shop;

  @override
  State<List_View> createState() => _List_ViewState();
}

class _List_ViewState extends State<List_View> {

  Future <List> getItems() async{
    var url = 'http://localhost:8888/php_flutter_shop/get_items.php?list=${widget.shop["id"]}';
    final response = await http.get(
        Uri.parse(url),
        headers: {'Accept': 'application/json'},
    );

    if (response.statusCode == 200) {
      String data = jsonDecode(response.body);
      //print("data String: $data");

      // Get muliti level json from php
      List <Map> data_list = [];
      String new_data = "";
      bool get_json = false;

      for(int c=0; c<data.length; c++)
      {
        if (data[c] == "{") {
          get_json = true;
          new_data += data[c];
        } 
        else if (data[c] == "}"){
          get_json = false;
          new_data += data[c];
          // print(new_data);
          
          // cast string to map
          Map data_map = Map.from(jsonDecode(new_data));
          // print(data_map);
          
          // Add map to list
          data_list.add(data_map);

          // reset string
          new_data = "";        
        }
        else {
          if (get_json){
            new_data += data[c];
          }
        }
      }
      print(data_list);
  
      return data_list;
    } else {
        throw Exception('Failed to load data');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[300],
      appBar: Top,
      body: Padding(
        padding: EdgeInsets.all(8.0),
        child: Column(
          children: [
            Center(child: List_Title(shop: widget.shop)),
            if (widget.shop['title'] != "")
              Center(child: Store_Title(shop: widget.shop) ),      
          
            Expanded(
              child: FutureBuilder(
                future: getItems(), 
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    List items = snapshot.data!;
                    return ListView.builder(
                      padding: const EdgeInsets.all(8),
                      itemCount: items.length,
                      itemBuilder: (BuildContext context, int index) {
                        return Item_Cont(item: items[index], list_color: widget.shop['color']);
                      }
                    );
                  } else if (snapshot.hasError) {
                    return Text("Server Error", style:NewTextStyle.Form_Error);
                  }
                return CircularProgressIndicator();
              }),
            )
          ]
        ),
      )
    );
  }

  @override
  void initState() {
    super.initState();
    getItems();
  }
}