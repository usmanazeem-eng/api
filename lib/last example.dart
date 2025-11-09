import 'package:flutter/material.dart';
import 'package:http/http.dart'as http;

import 'model/usermodel.dart';
class Lastexample extends StatefulWidget {
  const Lastexample({super.key});

  @override
  State<Lastexample> createState() => _LastexampleState();
}
/*Future<Usermodel> getusermodelapi() async{
  final response = await http.get(Uri.parse())
      if(response.statusCode==200){
        return Usermodel.fromJson(json);
      } else {
        
      }

}*/
class _LastexampleState extends State<Lastexample> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: AppBar(title: Text('last example of api'))),

    );
  }
}
