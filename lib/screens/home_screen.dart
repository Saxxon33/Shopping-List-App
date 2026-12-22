import 'package:flutter/material.dart';
// import 'package:shopping/screens/list_view.dart';
import 'package:shopping/Styles/text_styles.dart';
// import 'package:shopping/Styles/button_styles.dart';
import 'package:shopping/models/get_lists.dart';
import 'package:shopping/widgets/list_link.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return  Column(
      children: [
        Center(child: Text("Home Screen", style: NewTextStyle.Screen_Title)),

        SizedBox(height: 30,),
      
        FutureBuilder(
          future: get_Lists(), 
          builder:(context, snapshot) {
            if (snapshot.hasData) {
              List Shops = snapshot.data!;
              return Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(8),
                  itemCount: Shops.length,
                  itemBuilder: (BuildContext context, int index) {
                    return List_Link(shop: Shops[index]);
                  }
                ),
              );
            } else if (snapshot.hasError) {
              return Text("Server Error", style:NewTextStyle.Form_Error);
            }
            return CircularProgressIndicator();
          }),

        
 
      ],
    );
  }

  @override
    void initState() {
      super.initState();
      get_Lists();
    }
}