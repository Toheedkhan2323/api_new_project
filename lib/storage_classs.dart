import 'package:api_new_project/fetach_data.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

class StorageClasss extends StatefulWidget {
  const StorageClasss({super.key});

  @override
  State<StorageClasss> createState() => _StorageClasssState();
}

class _StorageClasssState extends State<StorageClasss> {
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const SizedBox(height: 69),
          TextFormField(
            controller: nameController,
            decoration: const InputDecoration(
              labelText: 'Name',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: phoneController,
            decoration: const InputDecoration(
              labelText: 'Phone',
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.phone,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: emailController,
            decoration: const InputDecoration(
              labelText: 'Email',
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 20),
          TextButton(
            onPressed: () {
              GetStorage getStorage = GetStorage();
              getStorage.write('name', nameController.text);
              getStorage.write('phone', phoneController.text);
              getStorage.write('email', emailController.text);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const FetachData()),
              );
            },
            child: const Text('Add Data'),
          ),
        ],
      ),
    );
  }
}