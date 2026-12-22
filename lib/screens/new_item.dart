// ignore_for_file: strict_top_level_inference, avoid_print, non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shopping/Styles/text_styles.dart';
import 'package:shopping/Styles/button_styles.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shopping/models/get_lists.dart';

class NewItem extends StatefulWidget {
  const NewItem({super.key});
  

  @override
  State<NewItem> createState() => _NewItemState();
}

class _NewItemState extends State<NewItem> {

  TextEditingController item_name = TextEditingController();
  String list_name = "1";
  bool urgent = false;
  int urgent_int = 0;
  String item_error = "";
  String quantity = "1"; 
  String quantity_error = "";
  bool errors = false;
  bool created = false;
  String created_item = "";
  bool server_error = false;

  List<DropdownMenuItem> List_Drop(List shops){
    List <DropdownMenuItem> drop_list  = [];
    for (Map m in shops){
      DropdownMenuItem d = DropdownMenuItem(value: m['id'], child: Text(m['name'], style: NewTextStyle.Form_Label));
      drop_list.add(d);
    }
    //DropdownMenuItem(value: '1', child: Text("Target", style: NewTextStyle.Form_Label)),
    return drop_list;
  }

  // ***************************************************
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children:[
          Center(child: Text("Add New Item", style: NewTextStyle.Screen_Title, )),
      
          SizedBox(height: 30),
            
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
         
          Text("Add Item To List", style: NewTextStyle.Form_Label),
          Row(
            children: [
              Expanded( 
                child: Container(
                  color: Colors.white,    
                  child:  FutureBuilder(
                    future: get_Lists(),
                    builder: (context, snapshot) {
                      if (snapshot.hasData) {
                        List shop = snapshot.data!;
                        return DropdownButton(
                          padding: EdgeInsets.symmetric(vertical: 5.0,horizontal: 20.0),
                          style: TextStyle(
                            backgroundColor: Colors.white,
                            color: Colors.black,
                          ),
                          underline: Container(color: Colors.transparent),
                          value: list_name,
                          items: List_Drop(shop),
                          onChanged: (value) {
                            setState(() {
                              list_name = value!;
                            });
                          },
                        );
                      } else if (snapshot.hasError) {
                        return Text('Server Error');
                      }
                      return CircularProgressIndicator();
                    }
                  ),
                  
                ),
              ),
            ]
          ),
      
          SizedBox(height: 30,),
            
          Text("Item Name", style: NewTextStyle.Form_Label ),
          TextField(
            controller: item_name,
            decoration: InputDecoration(
              //label: Text("Item name"),
              filled: true,
              fillColor: Colors.white, 
              
            ),
            /*
            onChanged: (value){
              setState(() {
                item_name = value;
              });
            },*/
          ),
          if (item_error != "")
            Text(item_error, style: NewTextStyle.Form_Error),
            
          SizedBox(height: 30,),
            
          Text("Item Quantity", style: NewTextStyle.Form_Label ),
          TextField(
            controller: TextEditingController()..text = quantity,
            keyboardType: TextInputType.number,
            inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.digitsOnly
              ],
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white, 
              
            ),
            onChanged: (value){
              setState(() {
                quantity = value;
              });
            },
          ),
          if (quantity_error != "")
            Text(quantity_error, style: NewTextStyle.Form_Error),
            
          SizedBox(height: 30,),
          Text("Is this item urgent?", style: NewTextStyle.Form_Label),
          Container(
            color: Colors.white,
            child: Checkbox(
              value: urgent,
              onChanged: (value){
                setState(() {
                  urgent = value!;
                });
              },
            ),
          ), 
      
          SizedBox(height: 30,),
      
          Center(
            child: TextButton(
              style: NewButtonStyle.Submit_Button,
              child: Text("Add Item", style: NewTextStyle.Submit_Button),
              onPressed: () {
                  Fomr_Submit();  
              },
            ),
          ),
        ]
      ),
    );
  }

  @override
    void initState() {
      super.initState();
      get_Lists();
    }

  Fomr_Submit(){
      created = false;
      server_error = false;
      errors = false;
      Valid_item_name();
      Valid_quantity();
      Valid_urgent();
      if (errors == false){
        process_form();
        // new_form();
      }
  }

  // --------------------------------------------------------
  Valid_item_name(){
    String item_name2 = item_name.text;
    setState(() {
      if (item_name2.isEmpty) {
          item_error = "Item Name is Empty";
          errors = true;
      } else {
        item_error = "";
      }
    });
  }

  // -----------------------------------------------------
  Valid_quantity(){
    setState(() {
      if (quantity == "0") {
          quantity_error = "Quantity can not be zero";
          errors = true;
      }
      else if (quantity.isEmpty) {
        quantity_error = "Quantity is empty";
        errors = true;
      } else {
          quantity_error = "";
      } 
    });
  }

  // ----------------------------------------
  Valid_urgent()
  {
    if (urgent == true)
      {urgent_int = 1;}
    else if (urgent == false)
      {urgent_int = 0;}
  }

  // ---------------------------------------------------
  new_form(){
    // print("reset form");
    setState(() {
      if (created == true) {
        String new_item = item_name.text;
        created_item = "New Item: $new_item added";
        item_name.text = "";
        quantity = "1";
        urgent = false;
        urgent_int = 0;
      }

      
    });
  }

  // --------------------------------------
  process_form(){
    print("errors: $errors");
    print(item_name.text);
    print(list_name);
    print("quantity: $quantity");
    print("Urgent: $urgent_int");  
    Post_Item();
  }

  String webpage = 'http://localhost:8888/php_flutter_shop/add_item.php';
  Future<void> Post_Item() async {
      try {
        final response = await http.post(
          Uri.parse(webpage),
          headers: <String, String>{
            'Content-Type': 'application/json; charset=UTF-8',
          },
          body: jsonEncode( <String, dynamic> {
            'item_name': item_name.text,
            'list_name': list_name,
            'quantity': quantity,
            'urgent' : urgent_int,
          }),
        );   
        var response2 = jsonDecode(jsonEncode(response.body));
        print(response2);
        setState(() {
          created = true;
          new_form();
        });    
      } catch (e) {
        print("Server Error");
        setState(() {
          created = false;
          server_error = true; 
        });
               
      }
      // print("created: $created");
      // print("server: $server_error");
    }

}