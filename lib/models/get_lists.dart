import 'package:http/http.dart' as http;
import 'dart:convert';

  
  Future <List> get_Lists() async{
    var url = 'http://localhost:8888/php_flutter_shop/get_lists.php';
    final response = await http.get(
        Uri.parse(url),
        headers: {'Accept': 'application/json'},
    );

    if (response.statusCode == 200) {
      String data = jsonDecode(response.body);
      //print("data String: $data");
    
    /*
      // Get List from php server
      List<String> php_list1 = List.from(jsonDecode(data));
      String php1 = php_list1[1];
      print('php_map: $php1');
    */

    /*
      // Get map from php server
      Map php_map = Map.from(jsonDecode(data));
      String php_map1 = php_map['store'];
      print("php: $php_map1");
    */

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