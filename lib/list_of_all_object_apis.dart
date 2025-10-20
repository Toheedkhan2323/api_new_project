import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class GetApis extends StatefulWidget {
  const GetApis({super.key});

  @override
  State<GetApis> createState() => _GetApisState();
}

class _GetApisState extends State<GetApis> {
  List<Map<String, dynamic>> objects = [];
  bool isLoading = true;
  String? errorMessage;
  String id='';

  Future<void> fetchData() async {
    Dio dio = Dio();
    try {
      final response = await dio.get('https://api.restful-api.dev/objects');
      final data=response.data;
      if (response.statusCode == 200) {
        setState(() {
          //objects=[Map<String,dynamic>.from(data)];
          objects =List<Map<String, dynamic>>.from(data);
          isLoading = false;
        });
      } else {
        setState(() {
          errorMessage = 'Unexpected status code: ${response.statusCode}';
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        errorMessage = 'Failed to load data: $e';
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage != null
          ? Center(child: Text(errorMessage!))
          : ListView.builder(
        itemCount: objects.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text("ID:${objects[index]['id']??""}")
                    ],
                  ),
                  Row(
                    children: [
                      const Text("Name: ", style: TextStyle(fontWeight: FontWeight.bold)),
                      Text(objects[index]['name']??""),
                    ],
                  ),
                  const Divider(),
                  Row(
                    children: [
                      const Text("Color: ", style: TextStyle(fontWeight: FontWeight.bold)),
                      Text(objects[index]['data']?['color']??''),
                    ],
                  ),
                  const Divider(),
                  Row(
                    children: [
                      const Text("Capacity: ", style: TextStyle(fontWeight: FontWeight.bold)),
                      Text(objects[index]['data']?['capacity']??''),
                    ],
                  ),
                  const Divider(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
