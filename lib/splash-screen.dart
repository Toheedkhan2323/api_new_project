import 'package:api_new_project/api_post.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';


class SplashSCreen extends StatefulWidget {
  const SplashSCreen({super.key});

  @override
  State<SplashSCreen> createState() => _SplashSCreenState();
}

class _SplashSCreenState extends State<SplashSCreen> {

  @override
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }
  islogin()async{
    GetStorage getStorage = GetStorage();
    String id=getStorage.read('user_id');
    if(id!=null){
      //Navigate to home screen
    }
    else{
      //navigate to insert screen
      Navigator.push(context, MaterialPageRoute(builder: (context)=>ApiPost()));
    }
  }
  // void initState() {
  //   // TODO: implement initState
  //   super.initState();
  //
  // }
  // isLogin()async{
  //   GetStorage getStorage=GetStorage();
  //   String id=getStorage.read('user_id');
  //   if(id!=null)
  //     {
  //       // naviagte to home screen
  //     }
  //   else
  //     {
  //       // login screen
  //     }
  // }
  @override

  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text("Data",style: TextStyle(
        color: Colors.black,fontWeight: FontWeight.bold,fontSize: 25
      ),),),
    );
  }
}
