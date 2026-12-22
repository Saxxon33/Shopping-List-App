// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:shopping/widgets/top_app.dart';
import 'package:shopping/Styles/text_styles.dart';
import 'package:shopping/Styles/button_styles.dart';


class NewList extends StatefulWidget {
  const NewList({super.key});

  @override
  State<NewList> createState() => _NewListState();
}

class _NewListState extends State<NewList> {
  TextEditingController _list_name = TextEditingController();
  TextEditingController _store = TextEditingController();
  String list_error = "";
  bool errors = false;
  bool server_error = false;
  bool created = false;
  String created_item = "";
  String list_color = '00308F';
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    backgroundColor: Colors.blue[300],
    appBar: Top,
    body: SingleChildScrollView(
      padding: EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(child: Text("Create a New List", style: NewTextStyle.Screen_Title)),

          SizedBox(height: 30,),

          if (created == true)
            Row( 
              children: [
                Expanded(child: Container(
                  color: Colors.green,
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                  child: Text(created_item, style: NewTextStyle.Form_Label),
                ))
              ],
            ),
          
          if (server_error == true)
            Row( 
              children: [
                Expanded(child: Container(
                  color: Colors.pink[400],
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                  child: Text("Server Error", style: NewTextStyle.Form_Label),
                ))
              ],
            ),

          if (created == true || server_error == true)
            SizedBox(height: 30),

          Text("List name", style: NewTextStyle.Form_Label ),
          TextField(
            controller: _list_name,
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white, 
              
            )),

          if (list_error != "")
            Text(list_error, style: NewTextStyle.Form_Error),
          
          SizedBox(height: 30,),

          Text("Store (Optional)", style: NewTextStyle.Form_Label),
          TextField(
            controller: _store,
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white, 
              
            )),

          SizedBox(height: 30),

          Text("Choose List Color", style: NewTextStyle.Form_Label),
          Row(
            children: [
              Expanded(
                child: Container(
                  color: Colors.white,
                  child: DropdownButton(
                      padding: EdgeInsets.symmetric(vertical: 5.0,horizontal: 20.0),
                      style: TextStyle(
                        backgroundColor: Colors.white,
                        color: Colors.black,
                        ),
                      underline: Container(color: Colors.transparent),
                      value: list_color,
                      items: [
                        DropdownMenuItem(value: '00308F', child: Text("Blue", style: NewTextStyle.Form_Label)),
                        DropdownMenuItem(value: '355E3B', child: Text("Green", style: NewTextStyle.Form_Label)),
                        DropdownMenuItem(value: 'C21807', child: Text("Red", style: NewTextStyle.Form_Label)),
                      ],
                      onChanged: (value) {
                        setState(() {
                          list_color = value!;
                        });
                      },
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 30,),

          Center(
            child: TextButton(
              style: NewButtonStyle.Submit_Button,
                child: Text("Create New List", style: NewTextStyle.Submit_Button),
                onPressed: () {
                  form_submit();
  
                }),
          ),
        ],
      )
    )
    );
  }

  //-------------------------------------
  form_submit(){
    errors = false;
    created = false;
    server_error = false;
    Valid_list();
    if (errors == false){
      process_form();
    }
  }


  // ----------------------------------------
  Valid_list () {
    setState(() {
      if (_list_name.text.isEmpty)
      {
        list_error = "List name empty";
        errors = true;
      } else {
        list_error = "";
      }
    });
    
  }

  // --------------------------------------
  Reset_Form(){
    setState(() {
      if (created == true) {
        String list_name_text = _list_name.text;
        created_item = "New Item: $list_name_text created";
        _list_name.text = "";
        _store.text = "";
        list_color = '00308F';
      }
    });     
  }

  // --------------------------------------
  process_form ()
  {
    print(_list_name.text);
    print(_store.text);
    Post_List();
  }

  // -------------------------------------------------------------------------
  String webpage = 'http://localhost:8888/php_flutter_shop/add_list.php';
  Future<void> Post_List() async {
      try {
        final response = await http.post(
          Uri.parse(webpage),
          headers: <String, String>{
            'Content-Type': 'application/json; charset=UTF-8',
          },
          body: jsonEncode( <String, dynamic> {
            'list': _list_name.text,
            'store': _store.text,
            'color': list_color,

          }),
        );
        var response2 = jsonDecode(jsonEncode(response.body));
        print(response2);
        setState(() {
          created = true;
          Reset_Form();
        });
      } catch (e){
        setState(() {
          server_error = true;
        });
        
      }
  }
}