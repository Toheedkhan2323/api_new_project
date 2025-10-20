import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

class FetachData extends StatefulWidget {
  const FetachData({super.key});

  @override
  State<FetachData> createState() => _FetachDataState();
}

class _FetachDataState extends State<FetachData> {
  String name='';
  String phone='';
  String email='';
  fatchData()async{
    GetStorage getStorage=GetStorage();
   name=getStorage.read("name");
   phone=getStorage.read('phone');
   email=getStorage.read('email');
   setState(() {
     
   });
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fatchData();
  }
    
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [SizedBox(height: 100,),
          Center(child: Text(name)),
          Text(phone),
          Text(email)
        ],
      ),
    );
  }
}
