import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
import 'package:shopping/Styles/text_styles.dart';
import 'package:shopping/Styles/button_styles.dart';
import 'package:shopping/screens/new_list.dart';
import 'package:shopping/widgets/list_cont.dart';
import "package:shopping/models/get_lists.dart";

class ListPage extends StatefulWidget {
  const ListPage({super.key});

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {

  List test_list = ["Dread", "Frustration", "Anger", "Hopelessness"];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("List page", style: NewTextStyle.Screen_Title),
        SizedBox(height:30),
    
        Center(
            child: TextButton(
              style: NewButtonStyle.Submit_Button,
              child: Text("Create new List", style: NewTextStyle.Submit_Button),
              onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => NewList()
                    ),
                  );
              }
            )
        ),
        
        SizedBox(height:30),

        Expanded(
          child: FutureBuilder(
            future: get_Lists(), 
            builder:(context, snapshot) {
              if (snapshot.hasData) {
                List data4 = snapshot.data!;
                return ListView.builder(
                  padding: const EdgeInsets.all(8),
                  itemCount: data4.length,
                  itemBuilder: (BuildContext context, int index) {
                    return List_Cont(shop: data4[index]);
                  }
                );
              } else if (snapshot.hasError) {
                return Text("Server Error", style:NewTextStyle.Form_Error);
              }
              return CircularProgressIndicator();
            }),
        ),
        
    
    
        
      ],
    );
  }

    @override
    void initState() {
      super.initState();
      get_Lists();
    }
}