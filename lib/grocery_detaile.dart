
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class GroceryDetaile extends StatefulWidget {
  final String id;

  const GroceryDetaile({super.key, required this.id});

  @override
  State<GroceryDetaile> createState() => _GroceryDetaileState();
}

class _GroceryDetaileState extends State<GroceryDetaile> {
  Map<String, dynamic>? recipe;
  List <String>ingredients=[];
  bool isLoading = true;
  String? errorMessage;

  Future<void> fetchData() async {
    try {
      Dio dio = Dio();
      final response = await dio.get("https://dummyjson.com/recipes/${widget.id}");
      final data = response.data;
   ingredients=List<String>.from(data['ingredients']??[]);
      setState(() {
        recipe = data;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = 'Failed to load recipe: $e';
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
      appBar: AppBar(title: const Text("Recipe Details")),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage != null
          ? Center(child: Text(errorMessage!))
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 1, // Single recipe
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.network(
                  recipe?['image'] ?? '',
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.broken_image, size: 200),
                ),
                const SizedBox(height: 16),
                Text(
                  recipe?['name'] ?? 'Unnamed Recipe',
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                const Text("Ingredients",
                    style: TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold)),
                Text("${ingredients.join()}"),
                // if (recipe?['ingredients'] != null)
                //   ...List<String>.from(recipe!['ingredients'])
                //       .asMap()
                //       .entries
                //       .map((entry) => Text("${entry.key + 1}. ${entry.value}")),
                const SizedBox(height: 16),
                const Text("Instructions",
                    style: TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold)),
                if (recipe?['instructions'] != null)
                  ...List<String>.from(recipe!['instructions'])
                      .asMap()
                      .entries
                      .map((entry) => Text("${entry.key + 1}. ${entry.value}")),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Prep Time"),
                    Text("${recipe?['prepTimeMinutes'] ?? 0} min"),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Cook Time"),
                    Text("${recipe?['cookTimeMinutes'] ?? 0} min"),
                  ],
                ),
                const SizedBox(height: 8),
                Text("Difficulty: ${recipe?['difficulty'] ?? 'N/A'}"),
                Text("Cuisine: ${recipe?['cuisine'] ?? 'N/A'}"),
                Text("Calories: ${recipe?['caloriesPerServing'] ?? 0}"),
                const SizedBox(height: 16),
                const Text("Tags",
                    style: TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold)),
                
                Text("${recipe?['tags']}")
                // Wrap(
                //   spacing: 6,
                //   children: recipe?['tags'] != null
                //       ? List<String>.from(recipe!['tags'])
                //       .map((tag) => Chip(label: Text(tag)))
                //       .toList()
                //       : [],
                // ),
              ],
            ),
          );
        },
      ),
    );
  }
}




// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
//
// class GroceryDetaile extends StatefulWidget {
//
//   const GroceryDetaile({super.key,});
//
//   @override
//   State<GroceryDetaile> createState() => _GroceryDetaileState();
// }
//
// class _GroceryDetaileState extends State<GroceryDetaile> {
//   List<Map<String, dynamic>> recipe = [];
//   List<Map<String, dynamic>> ingredients = [];
//   List<Map<String, dynamic>> instructions = [];
//
//   bool isLoading = true;
//   String? errorMessage;
//
//   Future<void> fetchData() async {
//     try {
//       Dio dio = Dio();
//       final response = await dio.get("https://dummyjson.com/recipes/");
//       final data = response.data;
//
//      // recipe = [data];
//       recipe = List<Map<String, dynamic>>.from(data['recipe'] ?? []);
//       ingredients = List<Map<String, dynamic>>.from(data['ingredients'] ?? []);
//       instructions = List<Map<String, dynamic>>.from(data['instructions'] ?? []);
//
//       setState(() => isLoading = false);
//     } catch (e) {
//       setState(() {
//         errorMessage = 'Failed to load recipe: $e';
//         isLoading = false;
//       });
//     }
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     fetchData();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Recipe Details")),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: ListView.builder(
//             itemCount: recipe.length,
//             shrinkWrap: true,
//             physics: const NeverScrollableScrollPhysics(),
//             itemBuilder: (context, index) {
//               final recepe = recipe[index];
//               final tags = List<String>.from(recepe['tags'] ?? []);
//
//               return Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Image.network(
//                     recepe['image'],
//                     height: 200,
//                     width: double.infinity,
//                     fit: BoxFit.cover,
//                   ),
//                   const SizedBox(height: 16),
//                   Text(
//                       'Name${recipe[index]['name']}',
//                     style: const TextStyle(
//                         fontSize: 22, fontWeight: FontWeight.bold),
//                   ),
//                   const SizedBox(height: 16),
//
//                   const Text("Ingredients",
//                       style: TextStyle(
//                           fontSize: 18, fontWeight: FontWeight.bold)),
//                   Text(ingredients[index]['ingredients']),
//                   const SizedBox(height: 16),
//
//                   const Text("Instructions",
//                       style: TextStyle(
//                           fontSize: 18, fontWeight: FontWeight.bold)),
//                   Text(instructions[index]['instructions']),
//                   const SizedBox(height: 16),
//
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       const Text("Prep Time"),
//                       Text("${recepe['prepTimeMinutes'] ?? 0} min"),
//                     ],
//                   ),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       const Text("Cook Time"),
//                       Text("${recepe['cookTimeMinutes'] ?? 0} min"),
//                     ],
//                   ),
//                   const SizedBox(height: 8),
//
//                   Text("Difficulty: ${recepe['difficulty'] ?? 'N/A'}"),
//                   Text("Cuisine: ${recepe['cuisine'] ?? 'N/A'}"),
//                   Text("Calories: ${recepe['caloriesPerServing'] ?? 0}"),
//
//                   const SizedBox(height: 16),
//                   const Text("Tags",
//                       style: TextStyle(
//                           fontSize: 18, fontWeight: FontWeight.bold)),
//                   Wrap(
//                     spacing: 6,
//                     children:
//                     tags.map((tag) => Chip(label: Text(tag))).toList(),
//                   ),
//                 ],
//               );
//             },
//           ),
//         ),
//       ),
//     );
//   }
// }
//
//
//
//
//
//
//
//
//
//
//
//
// // import 'package:dio/dio.dart';
// // import 'package:flutter/material.dart';
// //
// // class GroceryDetaile extends StatefulWidget {
// //   final String id;
// //   const GroceryDetaile({super.key, required this.id});
// //
// //   @override
// //   State<GroceryDetaile> createState() => _GroceryDetaileState();
// // }
// //
// // class _GroceryDetaileState extends State<GroceryDetaile> {
// //  List< Map<String, dynamic>> recipe=[];
// //  List< Map<String, dynamic>> ingredients=[];
// //  List< Map<String, dynamic>> instructions=[];
// //
// //   bool isLoading = true;
// //   String? errorMessage;
// //
// //   Future<void> fetchData() async {
// //     try {
// //       Dio dio = Dio();
// //       final response = await dio.get("https://dummyjson.com/recipes/${widget.id}");
// //       final data = response.data;
// //        recipe = List<Map<String,dynamic>>.from(data!['ingredients'] ?? []);
// //        ingredients = List<Map<String,dynamic>>.from(data['ingredients'] ?? []);
// //       instructions = List<Map<String,dynamic>>.from(data!['instructions'] ?? []);
// //      // final tags = List<String>.from(data!['tags'] ?? []);
// //       setState(() {
// //         recipe = data; // single recipe object
// //         isLoading = false;
// //       });
// //     } catch (e) {
// //       setState(() {
// //         errorMessage = 'Failed to load recipe: $e';
// //         isLoading = false;
// //       });
// //     }
// //   }
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     fetchData();
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: SingleChildScrollView(
// //         padding: const EdgeInsets.all(16),
// //         child: Card(
// //           elevation: 4,
// //           child: Padding(
// //             padding: const EdgeInsets.all(16.0),
// //             child: ListView.builder(
// //               itemCount: recipe.length,
// //               itemBuilder:(context,index){
// //                 final recepe=recipe[index];
// //                 final tags = List<String>.from(recepe['tags'] ?? []);
// //                 return Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: [
// //                     const SizedBox(height: 16),
// //                     Text(
// //                       'name${recipe[index]['name']}',
// //                       style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
// //                     ),
// //                     const SizedBox(height: 16),
// //
// //                     const Text("Ingredients", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
// //                     // ...ingredients.map((item) => Text("• $item")),
// //                    Text("ingredients${ingredients[index]['ingredients']}"),
// //                     const SizedBox(height: 16),
// //
// //                     const Text("Instructions", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
// //                    // ...instructions.map((step) => Text("➡ $step")),
// //                     const SizedBox(height: 16),
// //
// //                     Row(
// //                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                       children: [
// //                         const Text("Prep Time"),
// //                         Text("${recipe[index]['prepTimeMinutes'] ?? 0} min"),
// //                       ],
// //                     ),
// //                     Row(
// //                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                       children: [
// //                         const Text("Cook Time"),
// //                         Text("${recipe[index]['cookTimeMinutes'] ?? 0} min"),
// //                       ],
// //                     ),
// //                     const SizedBox(height: 8),
// //
// //                     Text("Difficulty: ${recipe[index]['difficulty'] ?? 'N/A'}"),
// //                     Text("Cuisine: ${recipe[index]['cuisine'] ?? 'N/A'}"),
// //                     Text("Calories: ${recipe[index]['caloriesPerServing'] ?? 0}"),
// //
// //                     const SizedBox(height: 16),
// //                     const Text("Tags", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
// //                     Wrap(
// //                       spacing: 6,
// //                       children: tags.map((tag) => Chip(label: Text(tag))).toList(),
// //                     ),
// //                   ],
// //                 );
// //               } ,
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
