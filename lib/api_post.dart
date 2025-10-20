import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

class ApiPost extends StatefulWidget {
  const ApiPost({super.key});

  @override
  State<ApiPost> createState() => _ApiPostState();
}

class _ApiPostState extends State<ApiPost> {
  bool isLoading = false;
  String? errorMessage;
  TextEditingController nameCOntroller=TextEditingController();
  TextEditingController yearOntroller=TextEditingController();
  TextEditingController priceOntroller=TextEditingController();
  TextEditingController cpuModelOntroller=TextEditingController();
  TextEditingController hardDriveController=TextEditingController();
  Future<void> postData() async {
    String url = 'https://api.restful-api.dev/objects';
    final Map<String, dynamic>requestBody = {
      'Name': nameCOntroller,
      'data': {
        'year': int.parse(yearOntroller.text),
        'price': double.parse(priceOntroller.text),
        'CPu Model': cpuModelOntroller,
        'Hard disk size': hardDriveController
      }
    };
    Dio dio = Dio();
    GetStorage getStorage=GetStorage();
    try {
      isLoading = true;
      setState(() {

      });
      final response = await dio.post(url, data: requestBody);
      if (response.statusCode == 200) {
        Text("Data successfull inserted");
        String id=response.data['id'];/// iska mtlb hain k data
        /// respnse k ander hi  data arhi hai
        getStorage.write('user_id', id);
         //String id=response.data['id'];
       //  getStorage.write('user_id', id);
        isLoading = false;
      }
    }
    catch (e) {
      errorMessage = '';
      setState(() {
        isLoading = false;
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [SizedBox(height: 100,),
          TextFormField(
            controller: nameCOntroller ,
            decoration: const InputDecoration(labelText: 'Name'),
          ),

          TextFormField(
            controller: yearOntroller,
            decoration: const InputDecoration(labelText: 'Year'),
            keyboardType: TextInputType.number,
          ),
          TextFormField(
            controller: priceOntroller,
            decoration: const InputDecoration(labelText: 'Price'),
            keyboardType: TextInputType.numberWithOptions(decimal: true),
          ),
          TextFormField(
            controller: cpuModelOntroller,
            decoration: const InputDecoration(labelText: 'CPU Model'),
          ),
          TextFormField(
            controller: hardDriveController,
            decoration: const InputDecoration(labelText: 'Hard Disk Size'),
          ),
          isLoading
              ? const Center(child: CircularProgressIndicator())
              : ElevatedButton(
            onPressed: postData,
            child: const Text('Submit Data'),
          ),
          const SizedBox(height: 20),

          if (errorMessage != null)
            Text(
              'Error:\n$errorMessage',
              style: const TextStyle(fontSize: 16, color: Colors.red),
            ),
        ],
      ),
    );
  }
}
/*

// Display API Response
          // if (responseMessage != null)
          //   Text(
          //     'Response:\n$responseMessage',
          //     style: const TextStyle(fontSize: 16, color: Colors.green),
          //   ),
          // Display Error Message
isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ElevatedButton(
                      onPressed: postData,
                      child: const Text('Submit Data'),
                    ),
              const SizedBox(height: 20),
              // Display API Response
              if (responseMessage != null)
                Text(
                  'Response:\n$responseMessage',
                  style: const TextStyle(fontSize: 16, color: Colors.green),
                ),
              // Display Error Message
              if (errorMessage != null)
                Text(
                  'Error:\n$errorMessage',
                  style: const TextStyle(fontSize: 16, color: Colors.red),
                ),
                    // String url = 'https://api.restful-api.dev/objects';
    // final Map<String, dynamic> requestBody = {
    //   'name': nameCOntroller.text,
    //   'data': {
    //     'year': int.tryParse(yearOntroller.text) ?? 0, // Convert to int
    //     'price': double.tryParse(priceOntroller.text) ?? 0.0, // Convert to double
    //     'CPU Model': cpuModelOntroller.text,
    //     'Hard disk size': hardDriveController.text,
    //   }
    // };

    // Dio dio = Dio();
    // try {
    //   setState(() {
    //     isLoading = true;
    //    // errorMessage = null; // Reset error message
    //     //responseMessage = null; // Reset response message
    //   });
    //
    //   final response = await dio.post(url, data: requestBody);
    //   if (response.statusCode == 200) {
    //
    //     Text("Data successfull inserted");
    //     // Parse the response data
    //     //final responseData = response.data;
    //     setState(() {
    //       // responseMessage =
    //       // 'ID: ${responseData['id']}\n'
    //       //     'Name: ${responseData['name']}\n'
    //       //     'Year: ${responseData['data']['year']}\n'
    //       //     'Price: ${responseData['data']['price']}\n'
    //       //     'CPU Model: ${responseData['data']['CPU Model']}\n'
    //       //     'Hard Disk Size: ${responseData['data']['Hard disk size']}\n'
    //       //     'Created At: ${responseData['createdAt']}';
    //       isLoading=false;
    //     });
    //   } else {
    //     setState(() {
    //       isLoading=false;
    //       setState(() {
    //
    //       });
    //       errorMessage = 'Failed to post data: Status ${response.statusCode}';
    //     });
    //   }
    // } catch (e) {
    //   setState(() {
    //     isLoading = false;
    //     errorMessage = 'Error: $e';
    //   });
    // } finally {
    //   setState(() {
    //     isLoading = false;
    //   });
* */

class UpdataAPIS extends StatefulWidget {
  const UpdataAPIS({super.key});

  @override
  State<UpdataAPIS> createState() => _UpdataAPISState();
}

class _UpdataAPISState extends State<UpdataAPIS> {
  TextEditingController nameController = TextEditingController();
  TextEditingController yearController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController cpuModelController = TextEditingController();
  TextEditingController hardDiskController = TextEditingController();
  TextEditingController colorController = TextEditingController();

  bool isLoading = false;
  String? errorMessage;
  String? successMessage;

  Future<void> fetch() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
      successMessage = null;
    });

    try {
      final Map<String, dynamic> requestBody = {
        'name': nameController.text,
        'data': {
          'year': int.tryParse(yearController.text) ?? 0,
          'price': double.tryParse(priceController.text) ?? 0.0,
          'CPU model': cpuModelController.text,
          'Hard disk size': hardDiskController.text,
          'color': colorController.text,
        }
      };

      Dio dio = Dio();
      final response = await dio.put(
        'https://api.restful-api.dev/objects/7',
        data: requestBody,
      );

      if (response.statusCode == 200) {
        setState(() {
          successMessage = "Data successfully updated!";
          isLoading = false;
        });
      } else {
        setState(() {
          errorMessage = "Invalid data or API error";
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        errorMessage = "Error: ${e.toString()}";
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(title: const Text("Update API",style: TextStyle(
        color: Colors.white,fontWeight: FontWeight.bold,fontSize: 25
      ),),
      backgroundColor: Colors.indigo,),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 20),
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Name'),
              ),
              TextFormField(
                controller: yearController,
                decoration: const InputDecoration(labelText: 'Year'),
                keyboardType: TextInputType.number,
              ),
              TextFormField(
                controller: priceController,
                decoration: const InputDecoration(labelText: 'Price'),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
              ),
              TextFormField(
                controller: cpuModelController,
                decoration: const InputDecoration(labelText: 'CPU Model'),
              ),
              TextFormField(
                controller: hardDiskController,
                decoration: const InputDecoration(labelText: 'Hard Disk Size'),
              ),
              TextFormField(
                controller: colorController,
                decoration: const InputDecoration(labelText: 'Color'),
              ),
              const SizedBox(height: 20),
              isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ElevatedButton(
                onPressed: fetch,
                child: const Text('Submit Data'),
              ),
              const SizedBox(height: 20),
              if (successMessage != null)
                Text(
                  successMessage!,
                  style: const TextStyle(color: Colors.green, fontSize: 16),
                ),
              if (errorMessage != null)
                Text(
                  errorMessage!,
                  style: const TextStyle(color: Colors.red, fontSize: 16),
                ),
            ],
          ),
        ),
      ),
    );
  }
}