import 'package:dio/dio.dart';
import 'package:flutter/material.dart';


class PostApi extends StatefulWidget {
  const PostApi({super.key});

  @override
  State<PostApi> createState() => _PostApiState();
}

class _PostApiState extends State<PostApi> {
  TextEditingController nameCOntroller=TextEditingController();
  TextEditingController yearOntroller=TextEditingController();
  TextEditingController priceOntroller=TextEditingController();
  TextEditingController cpuModelOntroller=TextEditingController();
  TextEditingController hardDriveController=TextEditingController();
  bool isLoading=false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Column(
        children: [SizedBox(height: 80,),
          TextFormField(controller: nameCOntroller,),
          TextFormField(controller: yearOntroller,),
          TextFormField(controller: priceOntroller,),
          TextFormField(controller: cpuModelOntroller,),
          TextFormField(controller: hardDriveController,),
          TextButton(onPressed: ()async{
            String url='https://api.restful-api.dev/objects';
            final Map<String, dynamic> requestBody={
              'name':nameCOntroller.text,
              'data': {
                'year': int.parse(yearOntroller.text),
                'price': double.parse(priceOntroller.text),
                'CPU Model': cpuModelOntroller.text,
                'Hard disk size':hardDriveController.text
              }
            } ;
            Dio dio=Dio();
            try{
              isLoading=true;
              setState(() {

              });
              final response=await dio.post(
                  url,
                  data:  requestBody
                // {
                //   'name':" Apple mack book pro",
                //   'data':[
                //     'year': 2019,
                //     'price': 183.4,
                //     'CPU Model':"intel",
                //     'Hard disk size':"2 TB"
                //   ]
                // }
              );

              if(response.statusCode==200)
              {
                // success---
              }
              else{
                // error
              }
            }
            catch(e){
              isLoading=false;
              setState(() {

              });
            }


          }, child: Text('Insert Data')),

          Text(nameCOntroller.text),
          Text(yearOntroller.text),
          // Text(priceOntroller.text),
          // Text(cpuModelOntroller.text),
          // Text(hardDriveController.text),
        ],
      ),),
    );
  }
}

