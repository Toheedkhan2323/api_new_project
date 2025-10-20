import 'package:api_new_project/api_post.dart';
import 'package:api_new_project/grocery.dart';
import 'package:api_new_project/list_of_all_object_apis.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
void main() async{
  await GetStorage.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: UpdataAPIS(),
       );
  }
}
